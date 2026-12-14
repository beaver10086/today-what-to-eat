-- Repair only exact latin1 misimports of UTF-8 demo values.
SET NAMES utf8mb4;
USE `what_to_eat`;
START TRANSACTION;
UPDATE `canteen` SET `canteen_name` = '演示一食堂'
WHERE `id` = 900001 AND BINARY `canteen_name` = BINARY CONVERT(CONVERT(CAST('演示一食堂' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `campus` = '演示校区'
WHERE `id` = 900001 AND BINARY `campus` = BINARY CONVERT(CONVERT(CAST('演示校区' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `location` = '一食堂主楼'
WHERE `id` = 900001 AND BINARY `location` = BINARY CONVERT(CONVERT(CAST('一食堂主楼' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `canteen_name` = '演示二食堂'
WHERE `id` = 900002 AND BINARY `canteen_name` = BINARY CONVERT(CONVERT(CAST('演示二食堂' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `campus` = '演示校区'
WHERE `id` = 900002 AND BINARY `campus` = BINARY CONVERT(CONVERT(CAST('演示校区' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `location` = '教学区北侧'
WHERE `id` = 900002 AND BINARY `location` = BINARY CONVERT(CONVERT(CAST('教学区北侧' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `canteen_name` = '演示三食堂'
WHERE `id` = 900003 AND BINARY `canteen_name` = BINARY CONVERT(CONVERT(CAST('演示三食堂' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `campus` = '演示校区'
WHERE `id` = 900003 AND BINARY `campus` = BINARY CONVERT(CONVERT(CAST('演示校区' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `canteen` SET `location` = '生活区东侧'
WHERE `id` = 900003 AND BINARY `location` = BINARY CONVERT(CONVERT(CAST('生活区东侧' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示面食档口'
WHERE `id` = 910001 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示面食档口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '1号窗口'
WHERE `id` = 910001 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('1号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '家常菜'
WHERE `id` = 910001 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('家常菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示家常小炒'
WHERE `id` = 910002 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示家常小炒' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '2号窗口'
WHERE `id` = 910002 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('2号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '面食'
WHERE `id` = 910002 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('面食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示麻辣香锅'
WHERE `id` = 910003 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示麻辣香锅' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '3号窗口'
WHERE `id` = 910003 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('3号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '川菜'
WHERE `id` = 910003 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('川菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示轻食沙拉'
WHERE `id` = 910004 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示轻食沙拉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '4号窗口'
WHERE `id` = 910004 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('4号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '轻食'
WHERE `id` = 910004 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('轻食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示饮品甜点'
WHERE `id` = 910005 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示饮品甜点' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '5号窗口'
WHERE `id` = 910005 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('5号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '饮品'
WHERE `id` = 910005 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('饮品' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示早餐面点'
WHERE `id` = 910006 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示早餐面点' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '1号窗口'
WHERE `id` = 910006 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('1号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '家常菜'
WHERE `id` = 910006 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('家常菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示黄焖鸡档口'
WHERE `id` = 910007 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示黄焖鸡档口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '2号窗口'
WHERE `id` = 910007 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('2号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '面食'
WHERE `id` = 910007 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('面食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示地方风味'
WHERE `id` = 910008 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示地方风味' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '3号窗口'
WHERE `id` = 910008 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('3号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '川菜'
WHERE `id` = 910008 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('川菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示米粉档口'
WHERE `id` = 910009 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示米粉档口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '4号窗口'
WHERE `id` = 910009 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('4号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '轻食'
WHERE `id` = 910009 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('轻食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示砂锅煲仔'
WHERE `id` = 910010 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示砂锅煲仔' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '5号窗口'
WHERE `id` = 910010 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('5号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '饮品'
WHERE `id` = 910010 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('饮品' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示清真风味'
WHERE `id` = 910011 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示清真风味' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '1号窗口'
WHERE `id` = 910011 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('1号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '家常菜'
WHERE `id` = 910011 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('家常菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示自选餐线'
WHERE `id` = 910012 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示自选餐线' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '2号窗口'
WHERE `id` = 910012 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('2号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '面食'
WHERE `id` = 910012 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('面食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示烧腊档口'
WHERE `id` = 910013 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示烧腊档口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '3号窗口'
WHERE `id` = 910013 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('3号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '川菜'
WHERE `id` = 910013 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('川菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示素食档口'
WHERE `id` = 910014 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示素食档口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '4号窗口'
WHERE `id` = 910014 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('4号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '轻食'
WHERE `id` = 910014 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('轻食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `shop_name` = '演示西点咖啡'
WHERE `id` = 910015 AND BINARY `shop_name` = BINARY CONVERT(CONVERT(CAST('演示西点咖啡' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `location_desc` = '5号窗口'
WHERE `id` = 910015 AND BINARY `location_desc` = BINARY CONVERT(CONVERT(CAST('5号窗口' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `shop` SET `cuisine` = '饮品'
WHERE `id` = 910015 AND BINARY `cuisine` = BINARY CONVERT(CONVERT(CAST('饮品' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '清淡'
WHERE `id` = 930001 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('清淡' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '香辣'
WHERE `id` = 930002 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('香辣' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '酸甜'
WHERE `id` = 930003 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('酸甜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '麻辣'
WHERE `id` = 930004 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('麻辣' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '蒜香'
WHERE `id` = 930005 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('蒜香' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '奶香'
WHERE `id` = 930006 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('奶香' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '咸鲜'
WHERE `id` = 930007 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('咸鲜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '不辣'
WHERE `id` = 930008 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('不辣' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '川菜'
WHERE `id` = 930009 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('川菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '家常菜'
WHERE `id` = 930010 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('家常菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '面食'
WHERE `id` = 930011 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('面食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '粤式'
WHERE `id` = 930012 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('粤式' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '轻食'
WHERE `id` = 930013 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('轻食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '清真风味'
WHERE `id` = 930014 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('清真风味' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '东北风味'
WHERE `id` = 930015 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('东北风味' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '鸡肉'
WHERE `id` = 930016 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('鸡肉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '牛肉'
WHERE `id` = 930017 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('牛肉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '猪肉'
WHERE `id` = 930018 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('猪肉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '鱼虾'
WHERE `id` = 930019 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('鱼虾' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '鸡蛋'
WHERE `id` = 930020 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('鸡蛋' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '豆制品'
WHERE `id` = 930021 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('豆制品' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '蔬菜'
WHERE `id` = 930022 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('蔬菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '奶制品'
WHERE `id` = 930023 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('奶制品' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '素食'
WHERE `id` = 930024 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('素食' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '清真'
WHERE `id` = 930025 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('清真' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '含花生'
WHERE `id` = 930026 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('含花生' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '含海鲜'
WHERE `id` = 930027 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('含海鲜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '早餐'
WHERE `id` = 930028 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('早餐' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '低脂'
WHERE `id` = 930029 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('低脂' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `tag` SET `tag_name` = '招牌推荐'
WHERE `id` = 930030 AND BINARY `tag_name` = BINARY CONVERT(CONVERT(CAST('招牌推荐' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '番茄炒蛋盖饭'
WHERE `id` = 920001 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('番茄炒蛋盖饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920001 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '宫保鸡丁饭'
WHERE `id` = 920002 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('宫保鸡丁饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920002 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '红烧肉盖饭'
WHERE `id` = 920003 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('红烧肉盖饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920003 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鱼香肉丝盖饭'
WHERE `id` = 920004 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鱼香肉丝盖饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920004 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '青椒肉丝盖饭'
WHERE `id` = 920005 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('青椒肉丝盖饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920005 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '香菇滑鸡饭'
WHERE `id` = 920006 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('香菇滑鸡饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920006 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '黄焖鸡米饭'
WHERE `id` = 920007 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('黄焖鸡米饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920007 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '咖喱鸡排饭'
WHERE `id` = 920008 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('咖喱鸡排饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920008 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '黑椒牛柳饭'
WHERE `id` = 920009 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('黑椒牛柳饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920009 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '糖醋里脊饭'
WHERE `id` = 920010 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('糖醋里脊饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920010 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '土豆牛腩饭'
WHERE `id` = 920011 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('土豆牛腩饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920011 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '照烧鸡腿饭'
WHERE `id` = 920012 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('照烧鸡腿饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920012 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '卤肉饭'
WHERE `id` = 920013 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('卤肉饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920013 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '扬州炒饭'
WHERE `id` = 920014 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('扬州炒饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920014 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '蛋炒饭'
WHERE `id` = 920015 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('蛋炒饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920015 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '扬州炒面'
WHERE `id` = 920016 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('扬州炒面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920016 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '牛肉拉面'
WHERE `id` = 920017 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('牛肉拉面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920017 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '番茄鸡蛋面'
WHERE `id` = 920018 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('番茄鸡蛋面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920018 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '炸酱面'
WHERE `id` = 920019 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('炸酱面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920019 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '重庆小面'
WHERE `id` = 920020 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('重庆小面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920020 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '酸菜鱼米线'
WHERE `id` = 920021 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('酸菜鱼米线' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920021 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '红烧牛肉粉'
WHERE `id` = 920022 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('红烧牛肉粉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920022 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '螺蛳粉'
WHERE `id` = 920023 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('螺蛳粉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920023 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '过桥米线'
WHERE `id` = 920024 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('过桥米线' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920024 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '馄饨'
WHERE `id` = 920025 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('馄饨' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920025 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鲜肉包'
WHERE `id` = 920026 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鲜肉包' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920026 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '小笼包'
WHERE `id` = 920027 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('小笼包' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920027 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '烧麦'
WHERE `id` = 920028 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('烧麦' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920028 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '葱油饼'
WHERE `id` = 920029 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('葱油饼' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920029 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '茶叶蛋'
WHERE `id` = 920030 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('茶叶蛋' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920030 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '香煎鸡排'
WHERE `id` = 920031 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('香煎鸡排' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920031 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '奥尔良鸡腿'
WHERE `id` = 920032 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('奥尔良鸡腿' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920032 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '孜然牛肉'
WHERE `id` = 920033 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('孜然牛肉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920033 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鱼香茄子'
WHERE `id` = 920034 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鱼香茄子' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920034 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '麻婆豆腐'
WHERE `id` = 920035 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('麻婆豆腐' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920035 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '地三鲜'
WHERE `id` = 920036 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('地三鲜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920036 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '清炒时蔬'
WHERE `id` = 920037 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('清炒时蔬' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920037 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '蒜蓉西兰花'
WHERE `id` = 920038 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('蒜蓉西兰花' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920038 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '手撕包菜'
WHERE `id` = 920039 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('手撕包菜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920039 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '酸辣土豆丝'
WHERE `id` = 920040 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('酸辣土豆丝' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920040 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '冬瓜排骨汤'
WHERE `id` = 920041 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('冬瓜排骨汤' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920041 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '紫菜蛋花汤'
WHERE `id` = 920042 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('紫菜蛋花汤' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920042 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '玉米排骨汤'
WHERE `id` = 920043 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('玉米排骨汤' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920043 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '皮蛋瘦肉粥'
WHERE `id` = 920044 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('皮蛋瘦肉粥' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920044 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '南瓜小米粥'
WHERE `id` = 920045 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('南瓜小米粥' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920045 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鸡蛋灌饼'
WHERE `id` = 920046 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鸡蛋灌饼' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920046 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '煎饺'
WHERE `id` = 920047 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('煎饺' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920047 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '锅贴'
WHERE `id` = 920048 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('锅贴' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920048 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '炸鸡块'
WHERE `id` = 920049 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('炸鸡块' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920049 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '烤肠'
WHERE `id` = 920050 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('烤肠' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920050 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鸡肉沙拉'
WHERE `id` = 920051 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鸡肉沙拉' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920051 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '牛肉藜麦碗'
WHERE `id` = 920052 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('牛肉藜麦碗' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920052 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '金枪鱼三明治'
WHERE `id` = 920053 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('金枪鱼三明治' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920053 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鸡蛋三明治'
WHERE `id` = 920054 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鸡蛋三明治' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920054 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '水果酸奶碗'
WHERE `id` = 920055 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('水果酸奶碗' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920055 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '全麦鸡胸卷'
WHERE `id` = 920056 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('全麦鸡胸卷' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920056 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '素什锦饭'
WHERE `id` = 920057 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('素什锦饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920057 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '香菇青菜面'
WHERE `id` = 920058 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('香菇青菜面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920058 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '豆腐蔬菜煲'
WHERE `id` = 920059 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('豆腐蔬菜煲' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920059 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '清真牛肉饭'
WHERE `id` = 920060 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('清真牛肉饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920060 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '孜然羊肉饭'
WHERE `id` = 920061 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('孜然羊肉饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920061 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '香辣鸡丁'
WHERE `id` = 920062 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('香辣鸡丁' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920062 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '水煮肉片'
WHERE `id` = 920063 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('水煮肉片' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920063 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '酸菜鱼'
WHERE `id` = 920064 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('酸菜鱼' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920064 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '红烧鱼块'
WHERE `id` = 920065 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('红烧鱼块' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920065 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '清蒸鸡腿'
WHERE `id` = 920066 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('清蒸鸡腿' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920066 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '蜜汁叉烧饭'
WHERE `id` = 920067 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('蜜汁叉烧饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920067 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '烧鸭饭'
WHERE `id` = 920068 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('烧鸭饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920068 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '咖喱牛肉饭'
WHERE `id` = 920069 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('咖喱牛肉饭' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920069 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '番茄牛腩面'
WHERE `id` = 920070 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('番茄牛腩面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920070 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '担担面'
WHERE `id` = 920071 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('担担面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920071 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鸡丝凉面'
WHERE `id` = 920072 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鸡丝凉面' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920072 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '凉拌木耳'
WHERE `id` = 920073 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('凉拌木耳' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920073 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '凉拌黄瓜'
WHERE `id` = 920074 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('凉拌黄瓜' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920074 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '卤鸡腿'
WHERE `id` = 920075 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('卤鸡腿' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920075 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '卤蛋'
WHERE `id` = 920076 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('卤蛋' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920076 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '烤红薯'
WHERE `id` = 920077 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('烤红薯' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920077 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '玉米棒'
WHERE `id` = 920078 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('玉米棒' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920078 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '煎蛋'
WHERE `id` = 920079 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('煎蛋' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920079 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '豆浆'
WHERE `id` = 920080 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('豆浆' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920080 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鲜榨橙汁'
WHERE `id` = 920081 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鲜榨橙汁' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920081 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '柠檬茶'
WHERE `id` = 920082 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('柠檬茶' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920082 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '珍珠奶茶'
WHERE `id` = 920083 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('珍珠奶茶' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920083 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '美式咖啡'
WHERE `id` = 920084 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('美式咖啡' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920084 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '拿铁'
WHERE `id` = 920085 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('拿铁' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920085 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '红豆双皮奶'
WHERE `id` = 920086 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('红豆双皮奶' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920086 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '杨枝甘露'
WHERE `id` = 920087 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('杨枝甘露' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920087 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '蛋挞'
WHERE `id` = 920088 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('蛋挞' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920088 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '奶油泡芙'
WHERE `id` = 920089 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('奶油泡芙' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920089 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '红豆面包'
WHERE `id` = 920090 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('红豆面包' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920090 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '吐司套餐'
WHERE `id` = 920091 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('吐司套餐' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920091 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '酸奶'
WHERE `id` = 920092 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('酸奶' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920092 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '绿豆汤'
WHERE `id` = 920093 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('绿豆汤' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920093 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '银耳羹'
WHERE `id` = 920094 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('银耳羹' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920094 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '芝麻汤圆'
WHERE `id` = 920095 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('芝麻汤圆' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920095 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '水果拼盘'
WHERE `id` = 920096 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('水果拼盘' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920096 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '凉皮'
WHERE `id` = 920097 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('凉皮' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度0级；数据仅用于联调。'
WHERE `id` = 920097 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度0级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '肉夹馍'
WHERE `id` = 920098 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('肉夹馍' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度1级；数据仅用于联调。'
WHERE `id` = 920098 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度1级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '鲜肉小馄饨'
WHERE `id` = 920099 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('鲜肉小馄饨' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度2级；数据仅用于联调。'
WHERE `id` = 920099 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度2级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `dish_name` = '牛肉煎饼'
WHERE `id` = 920100 AND BINARY `dish_name` = BINARY CONVERT(CONVERT(CAST('牛肉煎饼' AS BINARY) USING latin1) USING utf8mb4);
UPDATE `dish` SET `description` = '演示菜品，辣度3级；数据仅用于联调。'
WHERE `id` = 920100 AND BINARY `description` = BINARY CONVERT(CONVERT(CAST('演示菜品，辣度3级；数据仅用于联调。' AS BINARY) USING latin1) USING utf8mb4);
COMMIT;
