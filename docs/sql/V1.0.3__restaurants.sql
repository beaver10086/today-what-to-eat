-- 餐厅（楼层/美食餐厅）层级迁移：在 食堂 -> 档口 之间插入「餐厅」一级。
-- 依赖 V1.0.0__init.sql 与 V1.0.1__seed.sql；手动执行（项目未启用 Flyway）。
-- 固定使用 950xxx 段餐厅 ID、910016+ 段新档口、920101+ 段新菜品，便于清理。
USE `what_to_eat`;

-- 1) 新建餐厅表
CREATE TABLE IF NOT EXISTS `restaurant` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '主键',
  `canteen_id` bigint unsigned NOT NULL COMMENT '所属食堂 ID',
  `restaurant_name` varchar(50) NOT NULL COMMENT '餐厅/楼层名称',
  `floor` varchar(20) DEFAULT NULL COMMENT '楼层描述，如 一楼/二楼',
  `description` varchar(500) DEFAULT NULL COMMENT '简介',
  `sort_order` int NOT NULL DEFAULT 0 COMMENT '排序',
  `status` tinyint NOT NULL DEFAULT 1 COMMENT '1 营业 0 停业',
  `create_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `update_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `is_deleted` tinyint NOT NULL DEFAULT 0 COMMENT '0 正常 1 删除',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_canteen_restaurant` (`canteen_id`, `restaurant_name`, `is_deleted`),
  KEY `idx_canteen_id` (`canteen_id`),
  KEY `idx_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='食堂餐厅/楼层表';

-- 2) shop 增加 restaurant_id
SET @col_exists = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = 'what_to_eat' AND TABLE_NAME = 'shop' AND COLUMN_NAME = 'restaurant_id'
);
SET @sql = IF(@col_exists = 0,
  'ALTER TABLE `shop` ADD COLUMN `restaurant_id` bigint unsigned DEFAULT NULL COMMENT ''所属餐厅 ID'' AFTER `canteen_id`',
  'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

-- 3) 食堂：把 3 个演示食堂改名为李苑/桃苑/桂苑，并新增榕苑/兰苑
UPDATE `canteen` SET `canteen_name` = '李苑', `campus` = '本校区', `location` = '李苑生活区', `sort_order` = 0 WHERE `id` = 900001;
UPDATE `canteen` SET `canteen_name` = '桃苑', `campus` = '本校区', `location` = '桃苑教学区', `sort_order` = 1 WHERE `id` = 900002;
UPDATE `canteen` SET `canteen_name` = '桂苑', `campus` = '本校区', `location` = '桂苑宿舍区', `sort_order` = 2 WHERE `id` = 900003;
INSERT INTO `canteen` (`id`, `canteen_name`, `campus`, `location`, `open_time`, `close_time`, `sort_order`, `status`) VALUES
(900004, '榕苑', '本校区', '榕苑东侧', '06:30:00', '21:00:00', 3, 1),
(900005, '兰苑', '本校区', '兰苑西侧', '06:30:00', '21:00:00', 4, 1);

-- 4) 餐厅：每座食堂下属餐厅/楼层
INSERT INTO `restaurant` (`id`, `canteen_id`, `restaurant_name`, `floor`, `description`, `sort_order`, `status`) VALUES
(950001, 900001, '千叶园', '一楼', '李苑一楼，主打主食面点', 0, 1),
(950002, 900001, '文化美食餐厅', '二楼', '李苑二楼，综合风味餐厅', 1, 1),
(950003, 900001, '风味餐厅', '三楼', '李苑三楼，特色小吃', 2, 1),
(950004, 900002, '嘉树园', '一楼', '桃苑一楼，家常快餐', 0, 1),
(950005, 900002, '桃李餐厅', '二楼', '桃苑二楼，自选餐线', 1, 1),
(950006, 900002, '学子餐厅', '三楼', '桃苑三楼，风味档口', 2, 1),
(950007, 900003, '馨园', '一楼', '桂苑一楼，清真与轻食', 0, 1),
(950008, 900003, '雅园', '二楼', '桂苑二楼，小炒煲仔', 1, 1),
(950009, 900003, '桂园', '三楼', '桂苑三楼，烘焙饮品', 2, 1),
(950010, 900004, '榕香园', '一楼', '榕苑一楼，麻辣烫与盖饭', 0, 1),
(950011, 900004, '榕苑二楼美食', '二楼', '榕苑二楼，盖浇饭', 1, 1),
(950012, 900005, '兰馨园', '一楼', '兰苑一楼，砂锅粥品', 0, 1),
(950013, 900005, '兰苑二楼美食', '二楼', '兰苑二楼，煎饼面点', 1, 1);

-- 5) 把现有 15 个档口归属到对应餐厅
UPDATE `shop` SET `restaurant_id` = 950001 WHERE `id` = 910001;
UPDATE `shop` SET `restaurant_id` = 950002 WHERE `id` = 910002;
UPDATE `shop` SET `restaurant_id` = 950003 WHERE `id` = 910003;
UPDATE `shop` SET `restaurant_id` = 950001 WHERE `id` = 910004;
UPDATE `shop` SET `restaurant_id` = 950002 WHERE `id` = 910005;
UPDATE `shop` SET `restaurant_id` = 950004 WHERE `id` = 910006;
UPDATE `shop` SET `restaurant_id` = 950005 WHERE `id` = 910007;
UPDATE `shop` SET `restaurant_id` = 950006 WHERE `id` = 910008;
UPDATE `shop` SET `restaurant_id` = 950004 WHERE `id` = 910009;
UPDATE `shop` SET `restaurant_id` = 950005 WHERE `id` = 910010;
UPDATE `shop` SET `restaurant_id` = 950007 WHERE `id` = 910011;
UPDATE `shop` SET `restaurant_id` = 950008 WHERE `id` = 910012;
UPDATE `shop` SET `restaurant_id` = 950009 WHERE `id` = 910013;
UPDATE `shop` SET `restaurant_id` = 950007 WHERE `id` = 910014;
UPDATE `shop` SET `restaurant_id` = 950008 WHERE `id` = 910015;

-- 6) 为榕苑/兰苑补充档口与菜品，保证五座食堂都有可推荐菜品
INSERT INTO `shop` (`id`, `canteen_id`, `restaurant_id`, `shop_name`, `location_desc`, `open_time`, `close_time`, `cuisine`, `avg_price`, `rating`, `rating_count`, `status`, `sort_order`) VALUES
(910016, 900004, 950010, '榕苑麻辣烫', '1号窗口', '10:00:00', '20:30:00', '川菜', 12.00, 4.6, 32, 1, 0),
(910017, 900004, 950011, '榕苑盖浇饭', '2号窗口', '10:00:00', '20:30:00', '家常菜', 11.00, 4.5, 28, 1, 1),
(910018, 900005, 950012, '兰苑砂锅', '1号窗口', '10:00:00', '20:30:00', '粤式', 13.00, 4.7, 36, 1, 0),
(910019, 900005, 950013, '兰苑煎饼坊', '2号窗口', '07:00:00', '21:00:00', '面食', 8.00, 4.6, 40, 1, 1);

INSERT INTO `dish` (`id`, `shop_id`, `dish_name`, `price`, `category`, `meal_type`, `spice_level`, `calorie`, `description`, `is_signature`, `is_available`) VALUES
(920101, 910016, '招牌麻辣烫', 12.00, 2, 14, 3, 420, '榕苑麻辣烫，辣度3级。', 1, 1),
(920102, 910016, '番茄麻辣烫', 11.00, 3, 14, 1, 320, '榕苑麻辣烫，辣度1级。', 0, 1),
(920103, 910016, '牛肉麻辣烫', 14.00, 2, 14, 2, 460, '榕苑麻辣烫，辣度2级。', 0, 1),
(920104, 910017, '土豆烧牛肉盖饭', 11.00, 1, 6, 1, 540, '榕苑盖浇饭，辣度1级。', 0, 1),
(920105, 910017, '宫保鸡丁盖饭', 10.00, 1, 6, 2, 510, '榕苑盖浇饭，辣度2级。', 1, 1),
(920106, 910017, '清炒时蔬盖饭', 9.00, 1, 6, 0, 360, '榕苑盖浇饭，辣度0级。', 0, 1),
(920107, 910018, '招牌海鲜砂锅', 13.00, 4, 14, 1, 380, '兰苑砂锅，辣度1级。', 1, 1),
(920108, 910018, '菌菇鸡汤砂锅', 12.00, 4, 14, 0, 300, '兰苑砂锅，辣度0级。', 0, 1),
(920109, 910018, '番茄牛腩砂锅', 14.00, 4, 14, 1, 420, '兰苑砂锅，辣度1级。', 0, 1),
(920110, 910019, '杂粮煎饼', 8.00, 7, 7, 0, 290, '兰苑煎饼坊，辣度0级。', 0, 1),
(920111, 910019, '手抓饼', 7.00, 7, 7, 1, 330, '兰苑煎饼坊，辣度1级。', 1, 1),
(920112, 910019, '鸡蛋灌饼', 8.00, 7, 7, 0, 310, '兰苑煎饼坊，辣度0级。', 0, 1);

INSERT INTO `dish_tag` (`id`, `dish_id`, `tag_id`) VALUES
(940201, 920101, 930004),
(940202, 920101, 930016),
(940203, 920102, 930003),
(940204, 920102, 930021),
(940205, 920103, 930002),
(940206, 920103, 930017),
(940207, 920104, 930010),
(940208, 920104, 930017),
(940209, 920105, 930002),
(940210, 920105, 930016),
(940211, 920106, 930007),
(940212, 920106, 930021),
(940213, 920107, 930012),
(940214, 920107, 930019),
(940215, 920108, 930012),
(940216, 920108, 930021),
(940217, 920109, 930003),
(940218, 920109, 930017),
(940219, 920110, 930014),
(940220, 920110, 930022),
(940221, 920111, 930008),
(940222, 920111, 930011),
(940223, 920112, 930008),
(940224, 920112, 930011);
