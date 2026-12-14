package com.studyroom.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Size;
import java.math.BigDecimal;
import java.util.List;

public record RecommendationRequest(Integer mealType,
                                    List<Integer> mealTypes,
                                    @Min(1) Long canteenId,
                                    @Min(1) Long restaurantId,
                                    @Min(1) @Max(20) Integer limit,
                                    @Min(1) Long excludeRecommendationId,
                                    BigDecimal budgetMax,
                                    @Size(max = 500) String note) {
}
