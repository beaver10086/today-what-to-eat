package com.studyroom.service;

import com.studyroom.ai.RecommendationRanker;
import com.studyroom.common.BizException;
import com.studyroom.dto.DishTagWeight;
import com.studyroom.dto.DishView;
import com.studyroom.dto.FeedbackRequest;
import com.studyroom.dto.RecommendationRequest;
import com.studyroom.dto.RecommendationView;
import com.studyroom.dto.RecommendedDishView;
import com.studyroom.mapper.DishTagMapper;
import com.studyroom.mapper.FeedbackRecordMapper;
import com.studyroom.mapper.PreferenceMapper;
import com.studyroom.mapper.RecommendationItemMapper;
import com.studyroom.mapper.RecommendationMapper;
import com.studyroom.mapper.UserTasteProfileMapper;
import com.studyroom.model.Canteen;
import com.studyroom.model.DishTag;
import com.studyroom.model.FeedbackRecord;
import com.studyroom.model.Preference;
import com.studyroom.model.Recommendation;
import com.studyroom.model.RecommendationItem;
import com.studyroom.model.Restaurant;
import com.studyroom.model.UserTasteProfile;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class RecommendationService {
    private static final BigDecimal MAX_WEIGHT = new BigDecimal("10.00");
    private static final BigDecimal MIN_WEIGHT = new BigDecimal("-10.00");
    private static final String[] MEAL_NAMES = { "早餐", "午餐", "晚餐", "夜宵" };
    private static final int MODEL_CANDIDATE_LIMIT = 20;
    private final RecommendationMapper recommendationMapper;
    private final RecommendationItemMapper itemMapper;
    private final FeedbackRecordMapper feedbackMapper;
    private final PreferenceMapper preferenceMapper;
    private final UserTasteProfileMapper profileMapper;
    private final DishTagMapper dishTagMapper;
    private final CanteenService canteenService;
    private final RestaurantService restaurantService;
    private final RuleBasedAgentTextService agentTextService;
    private final RecommendationRanker ranker;

    public RecommendationService(RecommendationMapper recommendationMapper,
                                 RecommendationItemMapper itemMapper,
                                 FeedbackRecordMapper feedbackMapper,
                                 PreferenceMapper preferenceMapper,
                                 UserTasteProfileMapper profileMapper,
                                 DishTagMapper dishTagMapper,
                                 CanteenService canteenService,
                                 RestaurantService restaurantService,
                                 RuleBasedAgentTextService agentTextService,
                                 RecommendationRanker ranker) {
        this.recommendationMapper = recommendationMapper;
        this.itemMapper = itemMapper;
        this.feedbackMapper = feedbackMapper;
        this.preferenceMapper = preferenceMapper;
        this.profileMapper = profileMapper;
        this.dishTagMapper = dishTagMapper;
        this.canteenService = canteenService;
        this.restaurantService = restaurantService;
        this.agentTextService = agentTextService;
        this.ranker = ranker;
    }

    @Transactional
    public RecommendationView recommend(Long userId, RecommendationRequest request) {
        Preference preference = requirePreference(userId);
        Set<Long> excluded = new HashSet<>();
        if (request.excludeRecommendationId() != null) {
            Recommendation previous = requireOwnedRecommendation(request.excludeRecommendationId(), userId);
            for (RecommendationItem item : itemMapper.selectByRecommendationId(previous.getId())) {
                excluded.add(item.getDishId());
            }
        }
        return generate(userId, request, preference, excluded,
                request.canteenId(), request.restaurantId(), request.note());
    }

    @Transactional
    public void feedback(Long userId, Long recommendationId, FeedbackRequest request) {
        Recommendation recommendation = requireOwnedRecommendation(recommendationId, userId);
        boolean wasRecommended = itemMapper.selectByRecommendationId(recommendationId).stream()
                .anyMatch(item -> item.getDishId().equals(request.dishId()));
        if (!wasRecommended) {
            throw new BizException(400, "该菜品不属于本次推荐");
        }
        if (request.feedbackType() == 3) {
            throw new BizException(400, "换一组请使用 next 接口");
        }
        recordFeedback(userId, recommendationId, request);
        if (request.feedbackType() == 1 || request.feedbackType() == 2) {
            adjustProfile(userId, request.dishId(), request.feedbackType() == 1
                    ? BigDecimal.ONE : new BigDecimal("-2.00"));
        }
    }

    @Transactional
    public RecommendationView next(Long userId, Long recommendationId, FeedbackRequest request) {
        Recommendation previous = requireOwnedRecommendation(recommendationId, userId);
        boolean wasRecommended = itemMapper.selectByRecommendationId(recommendationId).stream()
                .anyMatch(item -> item.getDishId().equals(request.dishId()));
        if (!wasRecommended) {
            throw new BizException(400, "该菜品不属于本次推荐");
        }
        FeedbackRequest nextFeedback = new FeedbackRequest(request.dishId(), 3,
                request.reasonTag(), request.comment());
        recordFeedback(userId, recommendationId, nextFeedback);
        Preference preference = requirePreference(userId);
        RecommendationRequest nextRequest = new RecommendationRequest(previous.getMealType(),
                null, null, null, itemMapper.selectByRecommendationId(recommendationId).size(),
                recommendationId, previous.getBudgetMax(), null);
        Set<Long> excluded = new HashSet<>();
        itemMapper.selectByRecommendationId(recommendationId).forEach(item -> excluded.add(item.getDishId()));
        return generate(userId, nextRequest, preference, excluded, null, null, null);
    }

    private RecommendationView generate(Long userId, RecommendationRequest request,
                                        Preference preference, Set<Long> excluded,
                                        Long canteenId, Long restaurantId, String note) {
        long started = System.nanoTime();
        int mealMask = mealMaskOf(request);
        int maxSpice = preference.getMaxSpiceLevel() == null ? 3 : preference.getMaxSpiceLevel();
        BigDecimal budgetMax = minNullable(preference.getBudgetMax(), request.budgetMax());
        List<Long> dislikeIds = parseIds(preference.getDislikeTagIds());
        List<DishView> candidates = recommendationMapper.selectCandidates(
                mealMask, maxSpice, preference.getBudgetMin(), budgetMax, preference.getDietType(),
                new ArrayList<>(excluded), dislikeIds, canteenId, restaurantId);
        if (candidates.isEmpty()) {
            throw new BizException(404, "没有符合条件的菜品，请调整预算或口味问卷");
        }
        Map<Long, List<DishTagWeight>> tagsByDish = new HashMap<>();
        Map<Long, BigDecimal> weights = new HashMap<>();
        profileMapper.selectByUserId(userId).forEach(row -> weights.put(row.getTagId(), row.getWeight()));
        List<Long> ids = candidates.stream().map(DishView::id).toList();
        for (DishTagWeight row : dishTagMapper.selectTagsByDishIds(ids, userId)) {
            tagsByDish.computeIfAbsent(row.dishId(), ignored -> new ArrayList<>()).add(row);
        }
        Set<Long> negative = new HashSet<>();
        weights.forEach((tagId, weight) -> {
            if (weight.signum() < 0) {
                negative.add(tagId);
            }
        });
        List<ScoredDish> scored = candidates.stream()
                .filter(dish -> tagsByDish.getOrDefault(dish.id(), List.of()).stream()
                        .noneMatch(tag -> negative.contains(tag.tagId())))
                .map(dish -> score(dish, tagsByDish.getOrDefault(dish.id(), List.of()), weights))
                .sorted(Comparator.comparing(ScoredDish::score).reversed()
                        .thenComparing(item -> item.dish().id()))
                .toList();
        if (scored.isEmpty()) {
            throw new BizException(404, "没有符合当前忌口和画像的菜品");
        }
        int limit = Math.min(scored.size(), request.limit() == null ? 5 : request.limit());
        List<ScoredDish> selected = scored.stream().limit(limit).toList();
        boolean modelEnabled = ranker.enabled();
        List<Long> rankedIds = List.of();
        if (modelEnabled) {
            Map<Long, ScoredDish> shortlist = new LinkedHashMap<>();
            scored.stream().limit(Math.max(limit, MODEL_CANDIDATE_LIMIT))
                    .forEach(item -> shortlist.put(item.dish().id(), item));
            List<RecommendationRanker.Candidate> modelCandidates = shortlist.values().stream()
                    .map(item -> new RecommendationRanker.Candidate(
                            item.dish().id(), item.dish().dishName(), item.reason(), item.score()))
                    .toList();
            rankedIds = ranker.rank(modelCandidates, limit);
            if (!rankedIds.isEmpty()) {
                selected = rankedIds.stream().map(shortlist::get).toList();
            }
        }
        boolean modelUsed = !rankedIds.isEmpty();
        Recommendation recommendation = new Recommendation();
        recommendation.setRequestNo(UUID.randomUUID().toString().replace("-", ""));
        recommendation.setUserId(userId);
        // 多选时段时 request.mealType() 为 null，而 recommendation.meal_type 列 NOT NULL，
        // 必须从掩码还原一个代表序数，否则动态 INSERT 会省略该列导致插入失败
        recommendation.setMealType(request.mealType() != null ? request.mealType()
                : primaryMealType(mealMask));
        recommendation.setBudgetMax(budgetMax);
        recommendation.setSource(modelUsed ? 1 : 2);
        recommendation.setIsFallback(modelEnabled && !modelUsed ? 1 : 0);
        if (modelUsed) {
            String modelName = ranker.modelName();
            recommendation.setLlmModel(modelName.substring(0, Math.min(modelName.length(), 50)));
            recommendation.setPromptVersion(RecommendationRanker.PROMPT_VERSION);
        }
        recommendation.setCostMs((int) Math.max(0, (System.nanoTime() - started) / 1_000_000));
        recommendationMapper.insert(recommendation);
        List<RecommendedDishView> views = new ArrayList<>();
        int rank = 1;
        for (ScoredDish item : selected) {
            RecommendationItem row = new RecommendationItem();
            row.setRecommendationId(recommendation.getId());
            row.setDishId(item.dish().id());
            row.setShopId(item.dish().shopId());
            row.setRankNo(rank++);
            row.setScore(item.score());
            row.setReason(item.reason());
            itemMapper.insert(row);
            views.add(new RecommendedDishView(item.dish(), item.score(), item.reason()));
        }
        String aiSummary = buildAiSummary(canteenId, restaurantId, mealMask, note, selected.size());
        return new RecommendationView(recommendation.getId(), recommendation.getRequestNo(),
                recommendation.getMealType(), recommendation.getBudgetMax(), recommendation.getSource(),
                recommendation.getIsFallback(), recommendation.getCostMs(), aiSummary, views);
    }

    private int mealMaskOf(RecommendationRequest request) {
        int mask = 0;
        if (request.mealType() != null && request.mealType() >= 1 && request.mealType() <= 4) {
            mask |= (1 << (request.mealType() - 1));
        }
        if (request.mealTypes() != null) {
            for (Integer mt : request.mealTypes()) {
                // 前端时段 chips 使用位掩码值：1 早 / 2 午 / 4 晚 / 8 夜宵（与 dish.meal_type 一致）
                if (mt != null && mt >= 1 && mt <= 8) {
                    mask |= mt;
                }
            }
        }
        if (mask == 0) {
            throw new BizException(400, "请选择用餐时段");
        }
        return mask;
    }

    /** 从位掩码还原一个可落库的序数（1 早 / 2 午 / 3 晚 / 4 夜宵），取最早时段。 */
    private Integer primaryMealType(int mealMask) {
        if (mealMask <= 0) {
            return null;
        }
        return Integer.numberOfTrailingZeros(Integer.lowestOneBit(mealMask)) + 1;
    }

    private String buildAiSummary(Long canteenId, Long restaurantId, int mealMask, String note, int count) {
        String canteenName = null;
        if (canteenId != null) {
            try {
                Canteen canteen = canteenService.require(canteenId);
                canteenName = canteen.getCanteenName();
            } catch (BizException ignored) {
                canteenName = null;
            }
        }
        String restaurantName = null;
        if (restaurantId != null) {
            try {
                Restaurant restaurant = restaurantService.require(restaurantId);
                restaurantName = restaurant.getRestaurantName();
            } catch (BizException ignored) {
                restaurantName = null;
            }
        }
        List<String> mealNames = new ArrayList<>();
        for (int i = 0; i < MEAL_NAMES.length; i++) {
            if ((mealMask & (1 << i)) > 0) {
                mealNames.add(MEAL_NAMES[i]);
            }
        }
        return agentTextService.buildSummary(
                new RuleBasedAgentTextService.Context(canteenName, restaurantName, mealNames, note, count));
    }

    private ScoredDish score(DishView dish, List<DishTagWeight> tags, Map<Long, BigDecimal> weights) {
        BigDecimal score = BigDecimal.ZERO;
        List<String> matched = new ArrayList<>();
        for (DishTagWeight tag : tags) {
            BigDecimal weight = weights.getOrDefault(tag.tagId(), BigDecimal.ZERO);
            score = score.add(weight);
            if (weight.signum() > 0) {
                matched.add(tag.tagName());
            }
        }
        score = score.add(dish.rating() == null ? BigDecimal.ZERO
                : dish.rating().divide(BigDecimal.TEN, 2, RoundingMode.HALF_UP));
        String reason = matched.isEmpty() ? "符合预算、餐次和口味限制，综合评分较高"
                : "符合你对" + String.join("、", matched) + "的偏好";
        return new ScoredDish(dish, score.setScale(2, RoundingMode.HALF_UP), reason);
    }

    private void adjustProfile(Long userId, Long dishId, BigDecimal delta) {
        Map<Long, UserTasteProfile> existing = new LinkedHashMap<>();
        profileMapper.selectAllByUserId(userId).forEach(row -> existing.put(row.getTagId(), row));
        for (DishTag tag : dishTagMapper.selectByDishId(dishId)) {
            UserTasteProfile row = existing.get(tag.getTagId());
            BigDecimal old = row == null || row.getIsDeleted() == 1 ? BigDecimal.ZERO : row.getWeight();
            BigDecimal changed = old.add(delta).max(MIN_WEIGHT).min(MAX_WEIGHT);
            if (row == null) {
                row = new UserTasteProfile();
                row.setUserId(userId);
                row.setTagId(tag.getTagId());
                row.setWeight(changed);
                row.setSource(2);
                profileMapper.insert(row);
            } else {
                if (row.getIsDeleted() != null && row.getIsDeleted() == 1) {
                    profileMapper.setDeleted(row.getId(), 0);
                }
                row.setWeight(changed);
                row.setSource(2);
                row.setIsDeleted(0);
                profileMapper.update(row);
            }
        }
    }

    private void recordFeedback(Long userId, Long recommendationId, FeedbackRequest request) {
        FeedbackRecord record = new FeedbackRecord();
        record.setUserId(userId);
        record.setRecommendationId(recommendationId);
        record.setDishId(request.dishId());
        record.setFeedbackType(request.feedbackType());
        record.setReasonTag(request.reasonTag());
        record.setComment(request.comment());
        feedbackMapper.insert(record);
    }

    private Preference requirePreference(Long userId) {
        Preference preference = preferenceMapper.selectByUserId(userId);
        if (preference == null) {
            Preference fallback = new Preference();
            fallback.setUserId(userId);
            fallback.setMaxSpiceLevel(3);
            fallback.setBudgetMin(null);
            fallback.setBudgetMax(null);
            fallback.setDietType(0);
            fallback.setLikeTagIds("[]");
            fallback.setDislikeTagIds("[]");
            return fallback;
        }
        return preference;
    }

    private Recommendation requireOwnedRecommendation(Long id, Long userId) {
        Recommendation recommendation = recommendationMapper.selectById(id);
        if (recommendation == null || !recommendation.getUserId().equals(userId)) {
            throw new BizException(404, "推荐记录不存在");
        }
        return recommendation;
    }

    private List<Long> parseIds(String json) {
        if (json == null || json.isBlank()) {
            return List.of();
        }
        try {
            return new com.fasterxml.jackson.databind.ObjectMapper().readValue(json,
                    new com.fasterxml.jackson.core.type.TypeReference<>() { });
        } catch (com.fasterxml.jackson.core.JsonProcessingException exception) {
            throw new BizException(500, "问卷忌口数据格式异常");
        }
    }

    private BigDecimal minNullable(BigDecimal first, BigDecimal second) {
        if (first == null) {
            return second;
        }
        if (second == null) {
            return first;
        }
        return first.min(second);
    }

    private record ScoredDish(DishView dish, BigDecimal score, String reason) {
    }
}
