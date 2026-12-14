package com.studyroom.service;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.MonthDay;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.springframework.stereotype.Service;

/**
 * 轻量级「agent」文案服务：基于当前时段、临近节日、地点与用户的自由描述，
 * 生成一段口语化的今日推荐总结。无需外部大模型即可运行，适合课程演示。
 */
@Service
public class RuleBasedAgentTextService {
    private static final Map<MonthDay, String> FESTIVALS = new LinkedHashMap<>();
    static {
        FESTIVALS.put(MonthDay.of(1, 1), "元旦");
        FESTIVALS.put(MonthDay.of(2, 14), "情人节");
        FESTIVALS.put(MonthDay.of(3, 8), "妇女节");
        FESTIVALS.put(MonthDay.of(5, 1), "劳动节");
        FESTIVALS.put(MonthDay.of(6, 1), "儿童节");
        FESTIVALS.put(MonthDay.of(9, 10), "教师节");
        FESTIVALS.put(MonthDay.of(10, 1), "国庆节");
        FESTIVALS.put(MonthDay.of(12, 25), "圣诞节");
    }

    private static final String[] HINT_KEYWORDS = {
        "辣", "清淡", "甜", "酸", "汤", "粥", "面", "米饭", "饭", "蔬菜", "素", "肉",
        "鱼", "海鲜", "火锅", "烧烤", "凉", "热", "开胃", "暖", "饱"
    };

    public String buildSummary(Context context) {
        LocalDateTime now = LocalDateTime.now();
        StringBuilder sb = new StringBuilder();
        sb.append(timeOfDay(now.getHour())).append("，");
        String festival = nearestFestival(now.toLocalDate());
        if (festival != null) {
            sb.append(festival).append("，");
        }
        sb.append("为你");
        if (context.canteenName() != null && !context.canteenName().isBlank()) {
            sb.append("在").append(context.canteenName());
            if (context.restaurantName() != null && !context.restaurantName().isBlank()) {
                sb.append("·").append(context.restaurantName());
            }
        }
        if (context.mealNames() != null && !context.mealNames().isEmpty()) {
            sb.append("挑了适合").append(String.join("、", context.mealNames())).append("的");
        }
        sb.append(context.count()).append("道菜");
        if (context.note() != null && !context.note().isBlank()) {
            sb.append("。结合你的描述「").append(truncate(context.note(), 60)).append("」");
            List<String> hints = extractHints(context.note());
            if (!hints.isEmpty()) {
                sb.append("，我们更偏向").append(String.join("、", hints)).append("相关的口味");
            } else {
                sb.append("，我们优先选了清淡合胃口的选项");
            }
        }
        sb.append("。今天也要好好吃饭呀～");
        return sb.toString();
    }

    private List<String> extractHints(String note) {
        List<String> found = new ArrayList<>();
        for (String keyword : HINT_KEYWORDS) {
            if (note.contains(keyword)) {
                found.add(keyword);
            }
        }
        return found;
    }

    private String timeOfDay(int hour) {
        if (hour < 10) {
            return "早上好";
        }
        if (hour < 14) {
            return "中午好";
        }
        if (hour < 18) {
            return "下午好";
        }
        return "晚上好";
    }

    private String nearestFestival(LocalDate date) {
        MonthDay md = MonthDay.from(date);
        if (FESTIVALS.containsKey(md)) {
            return FESTIVALS.get(md) + "到了";
        }
        for (int d = 1; d <= 3; d++) {
            MonthDay near = MonthDay.from(date.minusDays(d));
            if (FESTIVALS.containsKey(near)) {
                return FESTIVALS.get(near) + "快到了";
            }
        }
        return null;
    }

    private String truncate(String text, int max) {
        return text.length() <= max ? text : text.substring(0, max) + "…";
    }

    public record Context(String canteenName, String restaurantName, List<String> mealNames, String note, int count) {
    }
}
