package com.studyroom.controller;

import com.studyroom.common.ApiResponse;
import com.studyroom.common.AuditAction;
import com.studyroom.common.PageResult;
import com.studyroom.dto.RestaurantRequest;
import com.studyroom.dto.RestaurantView;
import com.studyroom.service.RestaurantService;
import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Validated
@RestController
@RequestMapping("/api/restaurants")
public class RestaurantController {
    private final RestaurantService restaurantService;

    public RestaurantController(RestaurantService restaurantService) {
        this.restaurantService = restaurantService;
    }

    @GetMapping
    public ApiResponse<PageResult<RestaurantView>> list(
            @RequestParam(required = false) Long canteenId) {
        return ApiResponse.success(restaurantService.list(canteenId));
    }

    @GetMapping("/{id}")
    public ApiResponse<RestaurantView> get(@PathVariable @Min(1) Long id) {
        return ApiResponse.success(restaurantService.get(id));
    }

    @PostMapping
    @AuditAction(module = "restaurant", action = 1)
    public ApiResponse<RestaurantView> create(@RequestBody @Valid RestaurantRequest request) {
        return ApiResponse.success(restaurantService.create(request));
    }

    @PutMapping("/{id}")
    @AuditAction(module = "restaurant", action = 2)
    public ApiResponse<RestaurantView> update(@PathVariable @Min(1) Long id,
                                              @RequestBody @Valid RestaurantRequest request) {
        return ApiResponse.success(restaurantService.update(id, request));
    }

    @DeleteMapping("/{id}")
    @AuditAction(module = "restaurant", action = 3)
    public ApiResponse<Void> delete(@PathVariable @Min(1) Long id) {
        restaurantService.delete(id);
        return ApiResponse.success(null);
    }
}
