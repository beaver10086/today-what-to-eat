package com.studyroom.service;

import com.studyroom.common.BizException;
import com.studyroom.common.PageResult;
import com.studyroom.dto.RestaurantRequest;
import com.studyroom.dto.RestaurantView;
import com.studyroom.mapper.CanteenMapper;
import com.studyroom.mapper.RestaurantMapper;
import com.studyroom.mapper.ShopMapper;
import com.studyroom.model.Canteen;
import com.studyroom.model.Restaurant;
import java.util.List;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

@Service
public class RestaurantService {
    private final RestaurantMapper restaurantMapper;
    private final CanteenMapper canteenMapper;
    private final ShopMapper shopMapper;

    public RestaurantService(RestaurantMapper restaurantMapper, CanteenMapper canteenMapper,
                             ShopMapper shopMapper) {
        this.restaurantMapper = restaurantMapper;
        this.canteenMapper = canteenMapper;
        this.shopMapper = shopMapper;
    }

    @Transactional(readOnly = true)
    public PageResult<RestaurantView> list(Long canteenId) {
        List<RestaurantView> rows = restaurantMapper.selectByCanteenId(canteenId)
                .stream().map(RestaurantService::view).toList();
        return new PageResult<>(rows, (long) rows.size(), 1, Math.max(rows.size(), 1));
    }

    @Transactional(readOnly = true)
    public RestaurantView get(Long id) {
        return view(require(id));
    }

    @Transactional
    public RestaurantView create(RestaurantRequest request) {
        requireCanteen(request.canteenId());
        Restaurant restaurant = new Restaurant();
        apply(restaurant, request);
        restaurantMapper.insert(restaurant);
        return view(restaurant);
    }

    @Transactional
    public RestaurantView update(Long id, RestaurantRequest request) {
        Restaurant restaurant = require(id);
        requireCanteen(request.canteenId());
        apply(restaurant, request);
        restaurantMapper.update(restaurant);
        return view(require(id));
    }

    @Transactional
    public void delete(Long id) {
        require(id);
        if (shopMapper.countByRestaurantId(id) > 0) {
            throw new BizException(409, "餐厅下仍有档口，不能删除");
        }
        restaurantMapper.deleteById(id);
    }

    public Restaurant require(Long id) {
        Restaurant restaurant = id == null ? null : restaurantMapper.selectById(id);
        if (restaurant == null) {
            throw new BizException(404, "餐厅不存在");
        }
        return restaurant;
    }

    private void requireCanteen(Long canteenId) {
        Canteen canteen = canteenMapper.selectById(canteenId);
        if (canteen == null) {
            throw new BizException(404, "所属食堂不存在");
        }
    }

    private static void apply(Restaurant restaurant, RestaurantRequest request) {
        restaurant.setCanteenId(request.canteenId());
        restaurant.setRestaurantName(request.restaurantName().trim());
        restaurant.setFloor(request.floor());
        restaurant.setDescription(request.description());
        restaurant.setSortOrder(request.sortOrder() == null ? 0 : request.sortOrder());
        restaurant.setStatus(request.status() == null ? 1 : request.status());
    }

    private static RestaurantView view(Restaurant restaurant) {
        return new RestaurantView(restaurant.getId(), restaurant.getCanteenId(),
                restaurant.getRestaurantName(), restaurant.getFloor(), restaurant.getDescription(),
                restaurant.getSortOrder(), restaurant.getStatus());
    }
}
