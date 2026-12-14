package com.studyroom.mapper;

import com.studyroom.model.Restaurant;
import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface RestaurantMapper extends BaseMapper<Restaurant> {
    List<Restaurant> selectByCanteenId(@Param("canteenId") Long canteenId);

    long countByCanteenId(@Param("canteenId") Long canteenId);
}
