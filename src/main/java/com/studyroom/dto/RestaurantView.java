package com.studyroom.dto;

public record RestaurantView(Long id, Long canteenId, String restaurantName, String floor,
                             String description, Integer sortOrder, Integer status) {
}
