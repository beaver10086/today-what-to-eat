package com.studyroom.service;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.studyroom.common.BizException;
import com.studyroom.dto.PreferenceRequest;
import com.studyroom.dto.PreferenceView;
import com.studyroom.dto.TasteProfileView;
import com.studyroom.mapper.PreferenceMapper;
import com.studyroom.mapper.UserTasteProfileMapper;
import com.studyroom.model.Preference;
import com.studyroom.model.Tag;
import com.studyroom.model.UserTasteProfile;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class PreferenceService {
    private static final TypeReference<List<Long>> LONG_LIST = new TypeReference<>() { };
    private static final String[] DIET_AVOID_KEYWORDS = {
        "香菜", "葱", "洋葱", "姜", "蒜", "韭菜", "芹菜", "牛肉", "羊肉", "猪肉",
        "海鲜", "鱼", "虾", "蟹", "鸡蛋", "花生", "芒果", "木耳", "豆腐", "辣", "腥", "膻", "酸", "苦"
    };
    private final PreferenceMapper preferenceMapper;
    private final UserTasteProfileMapper profileMapper;
    private final TagService tagService;
    private final ObjectMapper objectMapper;

    public PreferenceService(PreferenceMapper preferenceMapper, UserTasteProfileMapper profileMapper,
                             TagService tagService, ObjectMapper objectMapper) {
        this.preferenceMapper = preferenceMapper;
        this.profileMapper = profileMapper;
        this.tagService = tagService;
        this.objectMapper = objectMapper;
    }

    @Transactional(readOnly = true)
    public PreferenceView get(Long userId) {
        Preference preference = preferenceMapper.selectByUserId(userId);
        if (preference == null) {
            throw new BizException(404, "还没有填写口味问卷");
        }
        return view(preference);
    }

    @Transactional
    public PreferenceView save(Long userId, PreferenceRequest request) {
        if (request.budgetMin() != null && request.budgetMax() != null
                && request.budgetMin().compareTo(request.budgetMax()) > 0) {
            throw new BizException(400, "预算下限不能高于上限");
        }
        Set<Long> likes = new LinkedHashSet<>(request.likeTagIds());
        Set<Long> dislikes = new LinkedHashSet<>(request.dislikeTagIds());
        if (!java.util.Collections.disjoint(likes, dislikes)) {
            throw new BizException(400, "喜欢和忌口标签不能重复");
        }
        Map<Long, Tag> tags = new LinkedHashMap<>();
        likes.forEach(id -> tags.put(id, tagService.require(id)));
        dislikes.forEach(id -> tags.put(id, tagService.require(id)));

        Preference preference = preferenceMapper.selectByUserId(userId);
        boolean create = preference == null;
        Set<Long> previousLikes = create ? Set.of() : new LinkedHashSet<>(fromJson(preference.getLikeTagIds()));
        Set<Long> previousDislikes = create ? Set.of() : new LinkedHashSet<>(fromJson(preference.getDislikeTagIds()));
        if (create) {
            preference = new Preference();
            preference.setUserId(userId);
        }
        preference.setMaxSpiceLevel(request.maxSpiceLevel());
        preference.setBudgetMin(request.budgetMin());
        preference.setBudgetMax(request.budgetMax());
        preference.setLikeTagIds(toJson(new ArrayList<>(likes)));
        preference.setDislikeTagIds(toJson(new ArrayList<>(dislikes)));
        preference.setDietType(request.dietType());
        preference.setFreeText(request.freeText());
        preference.setProfileSummary(summary(request, likes, dislikes, tags, request.freeText()));
        preference.setQuestionnaireVersion("v1");
        if (create) {
            preferenceMapper.insert(preference);
        } else {
            preferenceMapper.update(preference);
        }
        refreshProfile(userId, previousLikes, previousDislikes, likes, dislikes);
        return view(preference);
    }

    @Transactional(readOnly = true)
    public List<TasteProfileView> profile(Long userId) {
        List<TasteProfileView> views = new ArrayList<>();
        for (UserTasteProfile row : profileMapper.selectByUserId(userId)) {
            Tag tag = tagService.require(row.getTagId());
            views.add(new TasteProfileView(tag.getId(), tag.getTagName(), tag.getTagType(),
                    row.getWeight(), row.getSource()));
        }
        return views;
    }

    private void refreshProfile(Long userId, Set<Long> previousLikes, Set<Long> previousDislikes,
                                Set<Long> likes, Set<Long> dislikes) {
        List<UserTasteProfile> existing = profileMapper.selectAllByUserId(userId);
        Map<Long, UserTasteProfile> byTag = new LinkedHashMap<>();
        for (UserTasteProfile row : existing) {
            byTag.put(row.getTagId(), row);
        }
        Set<Long> allTags = union(likes, dislikes);
        allTags.addAll(byTag.keySet());
        for (Long tagId : allTags) {
            UserTasteProfile row = byTag.get(tagId);
            BigDecimal questionnaire = baseWeight(tagId, likes, dislikes);
            BigDecimal learned = row != null && row.getIsDeleted() == 0
                    && Integer.valueOf(2).equals(row.getSource())
                    ? row.getWeight().subtract(baseWeight(tagId, previousLikes, previousDislikes))
                    : BigDecimal.ZERO;
            BigDecimal weight = questionnaire.add(learned)
                    .max(new BigDecimal("-10.00")).min(new BigDecimal("10.00"));
            if (weight.signum() == 0) {
                if (row != null && row.getIsDeleted() == 0) {
                    profileMapper.setDeleted(row.getId(), 1);
                }
                continue;
            }
            if (row == null) {
                row = new UserTasteProfile();
                row.setUserId(userId);
                row.setTagId(tagId);
                row.setWeight(weight);
                row.setSource(learned.signum() == 0 ? 1 : 2);
                profileMapper.insert(row);
            } else {
                if (row.getIsDeleted() != null && row.getIsDeleted() == 1) {
                    profileMapper.setDeleted(row.getId(), 0);
                }
                row.setWeight(weight);
                row.setSource(learned.signum() == 0 ? 1 : 2);
                row.setIsDeleted(0);
                profileMapper.update(row);
            }
        }
    }

    private static BigDecimal baseWeight(Long tagId, Set<Long> likes, Set<Long> dislikes) {
        if (likes.contains(tagId)) {
            return new BigDecimal("5.00");
        }
        return dislikes.contains(tagId) ? new BigDecimal("-10.00") : BigDecimal.ZERO;
    }

    private String summary(PreferenceRequest request, Set<Long> likes, Set<Long> dislikes,
                           Map<Long, Tag> tags, String freeText) {
        List<String> likedNames = likes.stream().map(tags::get).map(Tag::getTagName).toList();
        List<String> dislikedNames = dislikes.stream().map(tags::get).map(Tag::getTagName).toList();
        String budget = request.budgetMax() == null ? "预算不限"
                : "单餐预算 " + (request.budgetMin() == null ? "0" : request.budgetMin().toPlainString())
                + " 至 " + request.budgetMax().toPlainString() + " 元";
        String diet = switch (request.dietType()) {
            case 1 -> "偏好素食";
            case 2 -> "清真饮食";
            case 3 -> "有其他饮食要求";
            default -> "饮食类型不限";
        };
        StringBuilder sb = new StringBuilder();
        sb.append("可接受辣度至 ").append(request.maxSpiceLevel()).append(" 级；").append(budget).append("；").append(diet)
                .append("；喜欢：").append(likedNames.isEmpty() ? "未指定" : String.join("、", likedNames))
                .append("；忌口：").append(dislikedNames.isEmpty() ? "无" : String.join("、", dislikedNames));
        if (freeText != null && !freeText.isBlank()) {
            List<String> avoids = extractDietAvoids(freeText);
            sb.append("；自由描述中的忌口：").append(avoids.isEmpty() ? "（未识别到具体食材，已记录原文）" : String.join("、", avoids));
        }
        return sb.toString();
    }

    private List<String> extractDietAvoids(String freeText) {
        List<String> found = new ArrayList<>();
        for (String keyword : DIET_AVOID_KEYWORDS) {
            if (freeText.contains(keyword)) {
                found.add(keyword);
            }
        }
        return found;
    }

    private PreferenceView view(Preference preference) {
        return new PreferenceView(preference.getMaxSpiceLevel(), preference.getBudgetMin(),
                preference.getBudgetMax(), fromJson(preference.getLikeTagIds()),
                fromJson(preference.getDislikeTagIds()), preference.getDietType(),
                preference.getFreeText(), preference.getProfileSummary(), preference.getQuestionnaireVersion());
    }

    private String toJson(List<Long> values) {
        try {
            return objectMapper.writeValueAsString(values);
        } catch (JsonProcessingException exception) {
            throw new BizException(500, "无法保存问卷数据");
        }
    }

    private List<Long> fromJson(String value) {
        try {
            return value == null ? List.of() : objectMapper.readValue(value, LONG_LIST);
        } catch (JsonProcessingException exception) {
            throw new BizException(500, "问卷数据格式异常");
        }
    }

    private static Set<Long> union(Set<Long> first, Set<Long> second) {
        Set<Long> combined = new LinkedHashSet<>(first);
        combined.addAll(second);
        return combined;
    }
}
