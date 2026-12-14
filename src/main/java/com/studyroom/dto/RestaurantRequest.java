package com.studyroom.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

public record RestaurantRequest(
        @NotNull @Min(1) Long canteenId,
        @NotBlank @Size(max = 50) String restaurantName,
        @Size(max = 20) String floor,
        @Size(max = 500) String description,
        Integer sortOrder,
        @Min(0) @Max(1) Integer status
) {
}
