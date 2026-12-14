package com.studyroom.service;

import static org.assertj.core.api.Assertions.assertThat;

import com.studyroom.service.RuleBasedAgentTextService.Context;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class RuleBasedAgentTextServiceTest {
    private RuleBasedAgentTextService service;

    @BeforeEach
    void setUp() {
        service = new RuleBasedAgentTextService();
    }

    @Test
    void includesCanteenRestaurantAndMealsInOrder() {
        String summary = service.buildSummary(new Context(
                "桃苑", "嘉树园", List.of("早餐", "午餐", "晚餐"), null, 5));

        assertThat(summary).contains("在桃苑·嘉树园")
                .contains("挑了适合早餐、午餐、晚餐的5道菜")
                .endsWith("今天也要好好吃饭呀～");
    }

    @Test
    void embedsFreeTextAndExtractsTasteHints() {
        String summary = service.buildSummary(new Context(
                null, null, List.of("午餐"), "想吃清淡点的，不要太辣", 3));

        assertThat(summary).contains("结合你的描述「想吃清淡点的，不要太辣」")
                .contains("更偏向")
                .contains("清淡")
                .contains("辣");
    }

    @Test
    void usesFallbackPhraseWhenNoteHasNoKnownHint() {
        String summary = service.buildSummary(new Context(
                null, null, List.of("晚餐"), "按你平时的来就行", 2));

        assertThat(summary).contains("优先选了清淡合胃口的选项");
    }

    @Test
    void omitsLocationAndMealsWhenAbsent() {
        String summary = service.buildSummary(new Context(null, null, List.of(), null, 1));

        assertThat(summary).doesNotContain("在")
                .contains("1道菜")
                .doesNotContain("挑了适合");
    }
}
