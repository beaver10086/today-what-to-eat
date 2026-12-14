-- Correct demo categories and replace the original generated tag pairs.
SET NAMES utf8mb4;
USE what_to_eat;
START TRANSACTION;
CREATE TEMPORARY TABLE demo_tag_repair (dish_id BIGINT UNSIGNED PRIMARY KEY);
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940001 AND a.tag_id = 930001 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940002 AND b.tag_id = 930009 AND b.is_deleted = 0
WHERE d.id = 920001 AND BINARY d.dish_name = BINARY '番茄炒蛋盖饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920002 AND BINARY dish_name = BINARY '宫保鸡丁饭' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940003 AND a.tag_id = 930002 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940004 AND b.tag_id = 930016 AND b.is_deleted = 0
WHERE d.id = 920002 AND BINARY d.dish_name = BINARY '宫保鸡丁饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920003 AND BINARY dish_name = BINARY '红烧肉盖饭' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940005 AND a.tag_id = 930003 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940006 AND b.tag_id = 930023 AND b.is_deleted = 0
WHERE d.id = 920003 AND BINARY d.dish_name = BINARY '红烧肉盖饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920004 AND BINARY dish_name = BINARY '鱼香肉丝盖饭' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940007 AND a.tag_id = 930004 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940008 AND b.tag_id = 930030 AND b.is_deleted = 0
WHERE d.id = 920004 AND BINARY d.dish_name = BINARY '鱼香肉丝盖饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920005 AND BINARY dish_name = BINARY '青椒肉丝盖饭' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940009 AND a.tag_id = 930005 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940010 AND b.tag_id = 930007 AND b.is_deleted = 0
WHERE d.id = 920005 AND BINARY d.dish_name = BINARY '青椒肉丝盖饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920006 AND BINARY dish_name = BINARY '香菇滑鸡饭' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940011 AND a.tag_id = 930006 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940012 AND b.tag_id = 930014 AND b.is_deleted = 0
WHERE d.id = 920006 AND BINARY d.dish_name = BINARY '香菇滑鸡饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920007 AND BINARY dish_name = BINARY '黄焖鸡米饭' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940013 AND a.tag_id = 930007 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940014 AND b.tag_id = 930021 AND b.is_deleted = 0
WHERE d.id = 920007 AND BINARY d.dish_name = BINARY '黄焖鸡米饭' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940015 AND a.tag_id = 930008 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940016 AND b.tag_id = 930028 AND b.is_deleted = 0
WHERE d.id = 920008 AND BINARY d.dish_name = BINARY '咖喱鸡排饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920009 AND BINARY dish_name = BINARY '黑椒牛柳饭' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940017 AND a.tag_id = 930009 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940018 AND b.tag_id = 930005 AND b.is_deleted = 0
WHERE d.id = 920009 AND BINARY d.dish_name = BINARY '黑椒牛柳饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920010 AND BINARY dish_name = BINARY '糖醋里脊饭' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940019 AND a.tag_id = 930010 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940020 AND b.tag_id = 930012 AND b.is_deleted = 0
WHERE d.id = 920010 AND BINARY d.dish_name = BINARY '糖醋里脊饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920011 AND BINARY dish_name = BINARY '土豆牛腩饭' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940021 AND a.tag_id = 930011 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940022 AND b.tag_id = 930019 AND b.is_deleted = 0
WHERE d.id = 920011 AND BINARY d.dish_name = BINARY '土豆牛腩饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920012 AND BINARY dish_name = BINARY '照烧鸡腿饭' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940023 AND a.tag_id = 930012 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940024 AND b.tag_id = 930026 AND b.is_deleted = 0
WHERE d.id = 920012 AND BINARY d.dish_name = BINARY '照烧鸡腿饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920013 AND BINARY dish_name = BINARY '卤肉饭' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940025 AND a.tag_id = 930013 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940026 AND b.tag_id = 930003 AND b.is_deleted = 0
WHERE d.id = 920013 AND BINARY d.dish_name = BINARY '卤肉饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920014 AND BINARY dish_name = BINARY '扬州炒饭' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940027 AND a.tag_id = 930014 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940028 AND b.tag_id = 930010 AND b.is_deleted = 0
WHERE d.id = 920014 AND BINARY d.dish_name = BINARY '扬州炒饭' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940029 AND a.tag_id = 930015 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940030 AND b.tag_id = 930017 AND b.is_deleted = 0
WHERE d.id = 920015 AND BINARY d.dish_name = BINARY '蛋炒饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920016 AND BINARY dish_name = BINARY '扬州炒面' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940031 AND a.tag_id = 930016 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940032 AND b.tag_id = 930024 AND b.is_deleted = 0
WHERE d.id = 920016 AND BINARY d.dish_name = BINARY '扬州炒面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920017 AND BINARY dish_name = BINARY '牛肉拉面' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940033 AND a.tag_id = 930017 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940034 AND b.tag_id = 930001 AND b.is_deleted = 0
WHERE d.id = 920017 AND BINARY d.dish_name = BINARY '牛肉拉面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920018 AND BINARY dish_name = BINARY '番茄鸡蛋面' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940035 AND a.tag_id = 930018 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940036 AND b.tag_id = 930008 AND b.is_deleted = 0
WHERE d.id = 920018 AND BINARY d.dish_name = BINARY '番茄鸡蛋面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920019 AND BINARY dish_name = BINARY '炸酱面' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940037 AND a.tag_id = 930019 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940038 AND b.tag_id = 930015 AND b.is_deleted = 0
WHERE d.id = 920019 AND BINARY d.dish_name = BINARY '炸酱面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920020 AND BINARY dish_name = BINARY '重庆小面' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940039 AND a.tag_id = 930020 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940040 AND b.tag_id = 930022 AND b.is_deleted = 0
WHERE d.id = 920020 AND BINARY d.dish_name = BINARY '重庆小面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920021 AND BINARY dish_name = BINARY '酸菜鱼米线' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940041 AND a.tag_id = 930021 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940042 AND b.tag_id = 930029 AND b.is_deleted = 0
WHERE d.id = 920021 AND BINARY d.dish_name = BINARY '酸菜鱼米线' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940043 AND a.tag_id = 930022 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940044 AND b.tag_id = 930006 AND b.is_deleted = 0
WHERE d.id = 920022 AND BINARY d.dish_name = BINARY '红烧牛肉粉' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920023 AND BINARY dish_name = BINARY '螺蛳粉' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940045 AND a.tag_id = 930023 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940046 AND b.tag_id = 930013 AND b.is_deleted = 0
WHERE d.id = 920023 AND BINARY d.dish_name = BINARY '螺蛳粉' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920024 AND BINARY dish_name = BINARY '过桥米线' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940047 AND a.tag_id = 930024 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940048 AND b.tag_id = 930020 AND b.is_deleted = 0
WHERE d.id = 920024 AND BINARY d.dish_name = BINARY '过桥米线' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920025 AND BINARY dish_name = BINARY '馄饨' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940049 AND a.tag_id = 930025 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940050 AND b.tag_id = 930027 AND b.is_deleted = 0
WHERE d.id = 920025 AND BINARY d.dish_name = BINARY '馄饨' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940051 AND a.tag_id = 930026 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940052 AND b.tag_id = 930004 AND b.is_deleted = 0
WHERE d.id = 920026 AND BINARY d.dish_name = BINARY '鲜肉包' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920027 AND BINARY dish_name = BINARY '小笼包' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940053 AND a.tag_id = 930027 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940054 AND b.tag_id = 930011 AND b.is_deleted = 0
WHERE d.id = 920027 AND BINARY d.dish_name = BINARY '小笼包' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920028 AND BINARY dish_name = BINARY '烧麦' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940055 AND a.tag_id = 930028 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940056 AND b.tag_id = 930018 AND b.is_deleted = 0
WHERE d.id = 920028 AND BINARY d.dish_name = BINARY '烧麦' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920029 AND BINARY dish_name = BINARY '葱油饼' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940057 AND a.tag_id = 930029 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940058 AND b.tag_id = 930025 AND b.is_deleted = 0
WHERE d.id = 920029 AND BINARY d.dish_name = BINARY '葱油饼' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920030 AND BINARY dish_name = BINARY '茶叶蛋' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940059 AND a.tag_id = 930030 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940060 AND b.tag_id = 930002 AND b.is_deleted = 0
WHERE d.id = 920030 AND BINARY d.dish_name = BINARY '茶叶蛋' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920031 AND BINARY dish_name = BINARY '香煎鸡排' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940061 AND a.tag_id = 930001 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940062 AND b.tag_id = 930009 AND b.is_deleted = 0
WHERE d.id = 920031 AND BINARY d.dish_name = BINARY '香煎鸡排' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920032 AND BINARY dish_name = BINARY '奥尔良鸡腿' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940063 AND a.tag_id = 930002 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940064 AND b.tag_id = 930016 AND b.is_deleted = 0
WHERE d.id = 920032 AND BINARY d.dish_name = BINARY '奥尔良鸡腿' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920033 AND BINARY dish_name = BINARY '孜然牛肉' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940065 AND a.tag_id = 930003 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940066 AND b.tag_id = 930023 AND b.is_deleted = 0
WHERE d.id = 920033 AND BINARY d.dish_name = BINARY '孜然牛肉' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920034 AND BINARY dish_name = BINARY '鱼香茄子' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940067 AND a.tag_id = 930004 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940068 AND b.tag_id = 930030 AND b.is_deleted = 0
WHERE d.id = 920034 AND BINARY d.dish_name = BINARY '鱼香茄子' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920035 AND BINARY dish_name = BINARY '麻婆豆腐' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940069 AND a.tag_id = 930005 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940070 AND b.tag_id = 930007 AND b.is_deleted = 0
WHERE d.id = 920035 AND BINARY d.dish_name = BINARY '麻婆豆腐' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920036 AND BINARY dish_name = BINARY '地三鲜' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940071 AND a.tag_id = 930006 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940072 AND b.tag_id = 930014 AND b.is_deleted = 0
WHERE d.id = 920036 AND BINARY d.dish_name = BINARY '地三鲜' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920037 AND BINARY dish_name = BINARY '清炒时蔬' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940073 AND a.tag_id = 930007 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940074 AND b.tag_id = 930021 AND b.is_deleted = 0
WHERE d.id = 920037 AND BINARY d.dish_name = BINARY '清炒时蔬' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940075 AND a.tag_id = 930008 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940076 AND b.tag_id = 930028 AND b.is_deleted = 0
WHERE d.id = 920038 AND BINARY d.dish_name = BINARY '蒜蓉西兰花' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920039 AND BINARY dish_name = BINARY '手撕包菜' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940077 AND a.tag_id = 930009 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940078 AND b.tag_id = 930005 AND b.is_deleted = 0
WHERE d.id = 920039 AND BINARY d.dish_name = BINARY '手撕包菜' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920040 AND BINARY dish_name = BINARY '酸辣土豆丝' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940079 AND a.tag_id = 930010 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940080 AND b.tag_id = 930012 AND b.is_deleted = 0
WHERE d.id = 920040 AND BINARY d.dish_name = BINARY '酸辣土豆丝' AND d.is_deleted = 0;
UPDATE dish SET category = 4
WHERE id = 920041 AND BINARY dish_name = BINARY '冬瓜排骨汤' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940081 AND a.tag_id = 930011 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940082 AND b.tag_id = 930019 AND b.is_deleted = 0
WHERE d.id = 920041 AND BINARY d.dish_name = BINARY '冬瓜排骨汤' AND d.is_deleted = 0;
UPDATE dish SET category = 4
WHERE id = 920042 AND BINARY dish_name = BINARY '紫菜蛋花汤' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940083 AND a.tag_id = 930012 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940084 AND b.tag_id = 930026 AND b.is_deleted = 0
WHERE d.id = 920042 AND BINARY d.dish_name = BINARY '紫菜蛋花汤' AND d.is_deleted = 0;
UPDATE dish SET category = 4
WHERE id = 920043 AND BINARY dish_name = BINARY '玉米排骨汤' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940085 AND a.tag_id = 930013 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940086 AND b.tag_id = 930003 AND b.is_deleted = 0
WHERE d.id = 920043 AND BINARY d.dish_name = BINARY '玉米排骨汤' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920044 AND BINARY dish_name = BINARY '皮蛋瘦肉粥' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940087 AND a.tag_id = 930014 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940088 AND b.tag_id = 930010 AND b.is_deleted = 0
WHERE d.id = 920044 AND BINARY d.dish_name = BINARY '皮蛋瘦肉粥' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920045 AND BINARY dish_name = BINARY '南瓜小米粥' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940089 AND a.tag_id = 930015 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940090 AND b.tag_id = 930017 AND b.is_deleted = 0
WHERE d.id = 920045 AND BINARY d.dish_name = BINARY '南瓜小米粥' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920046 AND BINARY dish_name = BINARY '鸡蛋灌饼' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940091 AND a.tag_id = 930016 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940092 AND b.tag_id = 930024 AND b.is_deleted = 0
WHERE d.id = 920046 AND BINARY d.dish_name = BINARY '鸡蛋灌饼' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940093 AND a.tag_id = 930017 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940094 AND b.tag_id = 930001 AND b.is_deleted = 0
WHERE d.id = 920047 AND BINARY d.dish_name = BINARY '煎饺' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920048 AND BINARY dish_name = BINARY '锅贴' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940095 AND a.tag_id = 930018 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940096 AND b.tag_id = 930008 AND b.is_deleted = 0
WHERE d.id = 920048 AND BINARY d.dish_name = BINARY '锅贴' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920049 AND BINARY dish_name = BINARY '炸鸡块' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940097 AND a.tag_id = 930019 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940098 AND b.tag_id = 930015 AND b.is_deleted = 0
WHERE d.id = 920049 AND BINARY d.dish_name = BINARY '炸鸡块' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920050 AND BINARY dish_name = BINARY '烤肠' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940099 AND a.tag_id = 930020 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940100 AND b.tag_id = 930022 AND b.is_deleted = 0
WHERE d.id = 920050 AND BINARY d.dish_name = BINARY '烤肠' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920051 AND BINARY dish_name = BINARY '鸡肉沙拉' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940101 AND a.tag_id = 930021 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940102 AND b.tag_id = 930029 AND b.is_deleted = 0
WHERE d.id = 920051 AND BINARY d.dish_name = BINARY '鸡肉沙拉' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920052 AND BINARY dish_name = BINARY '牛肉藜麦碗' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940103 AND a.tag_id = 930022 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940104 AND b.tag_id = 930006 AND b.is_deleted = 0
WHERE d.id = 920052 AND BINARY d.dish_name = BINARY '牛肉藜麦碗' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920053 AND BINARY dish_name = BINARY '金枪鱼三明治' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940105 AND a.tag_id = 930023 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940106 AND b.tag_id = 930013 AND b.is_deleted = 0
WHERE d.id = 920053 AND BINARY d.dish_name = BINARY '金枪鱼三明治' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920054 AND BINARY dish_name = BINARY '鸡蛋三明治' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940107 AND a.tag_id = 930024 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940108 AND b.tag_id = 930020 AND b.is_deleted = 0
WHERE d.id = 920054 AND BINARY d.dish_name = BINARY '鸡蛋三明治' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920055 AND BINARY dish_name = BINARY '水果酸奶碗' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940109 AND a.tag_id = 930025 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940110 AND b.tag_id = 930027 AND b.is_deleted = 0
WHERE d.id = 920055 AND BINARY d.dish_name = BINARY '水果酸奶碗' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920056 AND BINARY dish_name = BINARY '全麦鸡胸卷' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940111 AND a.tag_id = 930026 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940112 AND b.tag_id = 930004 AND b.is_deleted = 0
WHERE d.id = 920056 AND BINARY d.dish_name = BINARY '全麦鸡胸卷' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940113 AND a.tag_id = 930027 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940114 AND b.tag_id = 930011 AND b.is_deleted = 0
WHERE d.id = 920057 AND BINARY d.dish_name = BINARY '素什锦饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920058 AND BINARY dish_name = BINARY '香菇青菜面' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940115 AND a.tag_id = 930028 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940116 AND b.tag_id = 930018 AND b.is_deleted = 0
WHERE d.id = 920058 AND BINARY d.dish_name = BINARY '香菇青菜面' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940117 AND a.tag_id = 930029 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940118 AND b.tag_id = 930025 AND b.is_deleted = 0
WHERE d.id = 920059 AND BINARY d.dish_name = BINARY '豆腐蔬菜煲' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920060 AND BINARY dish_name = BINARY '清真牛肉饭' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940119 AND a.tag_id = 930030 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940120 AND b.tag_id = 930002 AND b.is_deleted = 0
WHERE d.id = 920060 AND BINARY d.dish_name = BINARY '清真牛肉饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920061 AND BINARY dish_name = BINARY '孜然羊肉饭' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940121 AND a.tag_id = 930001 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940122 AND b.tag_id = 930009 AND b.is_deleted = 0
WHERE d.id = 920061 AND BINARY d.dish_name = BINARY '孜然羊肉饭' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920062 AND BINARY dish_name = BINARY '香辣鸡丁' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940123 AND a.tag_id = 930002 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940124 AND b.tag_id = 930016 AND b.is_deleted = 0
WHERE d.id = 920062 AND BINARY d.dish_name = BINARY '香辣鸡丁' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920063 AND BINARY dish_name = BINARY '水煮肉片' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940125 AND a.tag_id = 930003 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940126 AND b.tag_id = 930023 AND b.is_deleted = 0
WHERE d.id = 920063 AND BINARY d.dish_name = BINARY '水煮肉片' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920064 AND BINARY dish_name = BINARY '酸菜鱼' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940127 AND a.tag_id = 930004 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940128 AND b.tag_id = 930030 AND b.is_deleted = 0
WHERE d.id = 920064 AND BINARY d.dish_name = BINARY '酸菜鱼' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940129 AND a.tag_id = 930005 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940130 AND b.tag_id = 930007 AND b.is_deleted = 0
WHERE d.id = 920065 AND BINARY d.dish_name = BINARY '红烧鱼块' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920066 AND BINARY dish_name = BINARY '清蒸鸡腿' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940131 AND a.tag_id = 930006 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940132 AND b.tag_id = 930014 AND b.is_deleted = 0
WHERE d.id = 920066 AND BINARY d.dish_name = BINARY '清蒸鸡腿' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920067 AND BINARY dish_name = BINARY '蜜汁叉烧饭' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940133 AND a.tag_id = 930007 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940134 AND b.tag_id = 930021 AND b.is_deleted = 0
WHERE d.id = 920067 AND BINARY d.dish_name = BINARY '蜜汁叉烧饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920068 AND BINARY dish_name = BINARY '烧鸭饭' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940135 AND a.tag_id = 930008 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940136 AND b.tag_id = 930028 AND b.is_deleted = 0
WHERE d.id = 920068 AND BINARY d.dish_name = BINARY '烧鸭饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920069 AND BINARY dish_name = BINARY '咖喱牛肉饭' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940137 AND a.tag_id = 930009 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940138 AND b.tag_id = 930005 AND b.is_deleted = 0
WHERE d.id = 920069 AND BINARY d.dish_name = BINARY '咖喱牛肉饭' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920070 AND BINARY dish_name = BINARY '番茄牛腩面' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940139 AND a.tag_id = 930010 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940140 AND b.tag_id = 930012 AND b.is_deleted = 0
WHERE d.id = 920070 AND BINARY d.dish_name = BINARY '番茄牛腩面' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940141 AND a.tag_id = 930011 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940142 AND b.tag_id = 930019 AND b.is_deleted = 0
WHERE d.id = 920071 AND BINARY d.dish_name = BINARY '担担面' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920072 AND BINARY dish_name = BINARY '鸡丝凉面' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940143 AND a.tag_id = 930012 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940144 AND b.tag_id = 930026 AND b.is_deleted = 0
WHERE d.id = 920072 AND BINARY d.dish_name = BINARY '鸡丝凉面' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940145 AND a.tag_id = 930013 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940146 AND b.tag_id = 930003 AND b.is_deleted = 0
WHERE d.id = 920073 AND BINARY d.dish_name = BINARY '凉拌木耳' AND d.is_deleted = 0;
UPDATE dish SET category = 3
WHERE id = 920074 AND BINARY dish_name = BINARY '凉拌黄瓜' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940147 AND a.tag_id = 930014 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940148 AND b.tag_id = 930010 AND b.is_deleted = 0
WHERE d.id = 920074 AND BINARY d.dish_name = BINARY '凉拌黄瓜' AND d.is_deleted = 0;
UPDATE dish SET category = 2
WHERE id = 920075 AND BINARY dish_name = BINARY '卤鸡腿' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940149 AND a.tag_id = 930015 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940150 AND b.tag_id = 930017 AND b.is_deleted = 0
WHERE d.id = 920075 AND BINARY d.dish_name = BINARY '卤鸡腿' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920076 AND BINARY dish_name = BINARY '卤蛋' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940151 AND a.tag_id = 930016 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940152 AND b.tag_id = 930024 AND b.is_deleted = 0
WHERE d.id = 920076 AND BINARY d.dish_name = BINARY '卤蛋' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920077 AND BINARY dish_name = BINARY '烤红薯' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940153 AND a.tag_id = 930017 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940154 AND b.tag_id = 930001 AND b.is_deleted = 0
WHERE d.id = 920077 AND BINARY d.dish_name = BINARY '烤红薯' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920078 AND BINARY dish_name = BINARY '玉米棒' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940155 AND a.tag_id = 930018 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940156 AND b.tag_id = 930008 AND b.is_deleted = 0
WHERE d.id = 920078 AND BINARY d.dish_name = BINARY '玉米棒' AND d.is_deleted = 0;
UPDATE dish SET category = 5
WHERE id = 920079 AND BINARY dish_name = BINARY '煎蛋' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940157 AND a.tag_id = 930019 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940158 AND b.tag_id = 930015 AND b.is_deleted = 0
WHERE d.id = 920079 AND BINARY d.dish_name = BINARY '煎蛋' AND d.is_deleted = 0;
UPDATE dish SET category = 6
WHERE id = 920080 AND BINARY dish_name = BINARY '豆浆' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940159 AND a.tag_id = 930020 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940160 AND b.tag_id = 930022 AND b.is_deleted = 0
WHERE d.id = 920080 AND BINARY d.dish_name = BINARY '豆浆' AND d.is_deleted = 0;
UPDATE dish SET category = 6
WHERE id = 920081 AND BINARY dish_name = BINARY '鲜榨橙汁' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940161 AND a.tag_id = 930021 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940162 AND b.tag_id = 930029 AND b.is_deleted = 0
WHERE d.id = 920081 AND BINARY d.dish_name = BINARY '鲜榨橙汁' AND d.is_deleted = 0;
UPDATE dish SET category = 6
WHERE id = 920082 AND BINARY dish_name = BINARY '柠檬茶' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940163 AND a.tag_id = 930022 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940164 AND b.tag_id = 930006 AND b.is_deleted = 0
WHERE d.id = 920082 AND BINARY d.dish_name = BINARY '柠檬茶' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940165 AND a.tag_id = 930023 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940166 AND b.tag_id = 930013 AND b.is_deleted = 0
WHERE d.id = 920083 AND BINARY d.dish_name = BINARY '珍珠奶茶' AND d.is_deleted = 0;
UPDATE dish SET category = 6
WHERE id = 920084 AND BINARY dish_name = BINARY '美式咖啡' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940167 AND a.tag_id = 930024 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940168 AND b.tag_id = 930020 AND b.is_deleted = 0
WHERE d.id = 920084 AND BINARY d.dish_name = BINARY '美式咖啡' AND d.is_deleted = 0;
UPDATE dish SET category = 6
WHERE id = 920085 AND BINARY dish_name = BINARY '拿铁' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940169 AND a.tag_id = 930025 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940170 AND b.tag_id = 930027 AND b.is_deleted = 0
WHERE d.id = 920085 AND BINARY d.dish_name = BINARY '拿铁' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920086 AND BINARY dish_name = BINARY '红豆双皮奶' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940171 AND a.tag_id = 930026 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940172 AND b.tag_id = 930004 AND b.is_deleted = 0
WHERE d.id = 920086 AND BINARY d.dish_name = BINARY '红豆双皮奶' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920087 AND BINARY dish_name = BINARY '杨枝甘露' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940173 AND a.tag_id = 930027 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940174 AND b.tag_id = 930011 AND b.is_deleted = 0
WHERE d.id = 920087 AND BINARY d.dish_name = BINARY '杨枝甘露' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920088 AND BINARY dish_name = BINARY '蛋挞' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940175 AND a.tag_id = 930028 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940176 AND b.tag_id = 930018 AND b.is_deleted = 0
WHERE d.id = 920088 AND BINARY d.dish_name = BINARY '蛋挞' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920089 AND BINARY dish_name = BINARY '奶油泡芙' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940177 AND a.tag_id = 930029 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940178 AND b.tag_id = 930025 AND b.is_deleted = 0
WHERE d.id = 920089 AND BINARY d.dish_name = BINARY '奶油泡芙' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920090 AND BINARY dish_name = BINARY '红豆面包' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940179 AND a.tag_id = 930030 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940180 AND b.tag_id = 930002 AND b.is_deleted = 0
WHERE d.id = 920090 AND BINARY d.dish_name = BINARY '红豆面包' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920091 AND BINARY dish_name = BINARY '吐司套餐' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940181 AND a.tag_id = 930001 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940182 AND b.tag_id = 930009 AND b.is_deleted = 0
WHERE d.id = 920091 AND BINARY d.dish_name = BINARY '吐司套餐' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920092 AND BINARY dish_name = BINARY '酸奶' AND category = 1 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940183 AND a.tag_id = 930002 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940184 AND b.tag_id = 930016 AND b.is_deleted = 0
WHERE d.id = 920092 AND BINARY d.dish_name = BINARY '酸奶' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920093 AND BINARY dish_name = BINARY '绿豆汤' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940185 AND a.tag_id = 930003 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940186 AND b.tag_id = 930023 AND b.is_deleted = 0
WHERE d.id = 920093 AND BINARY d.dish_name = BINARY '绿豆汤' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920094 AND BINARY dish_name = BINARY '银耳羹' AND category = 3 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940187 AND a.tag_id = 930004 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940188 AND b.tag_id = 930030 AND b.is_deleted = 0
WHERE d.id = 920094 AND BINARY d.dish_name = BINARY '银耳羹' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920095 AND BINARY dish_name = BINARY '芝麻汤圆' AND category = 4 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940189 AND a.tag_id = 930005 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940190 AND b.tag_id = 930007 AND b.is_deleted = 0
WHERE d.id = 920095 AND BINARY d.dish_name = BINARY '芝麻汤圆' AND d.is_deleted = 0;
UPDATE dish SET category = 7
WHERE id = 920096 AND BINARY dish_name = BINARY '水果拼盘' AND category = 5 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940191 AND a.tag_id = 930006 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940192 AND b.tag_id = 930014 AND b.is_deleted = 0
WHERE d.id = 920096 AND BINARY d.dish_name = BINARY '水果拼盘' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920097 AND BINARY dish_name = BINARY '凉皮' AND category = 6 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940193 AND a.tag_id = 930007 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940194 AND b.tag_id = 930021 AND b.is_deleted = 0
WHERE d.id = 920097 AND BINARY d.dish_name = BINARY '凉皮' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920098 AND BINARY dish_name = BINARY '肉夹馍' AND category = 7 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940195 AND a.tag_id = 930008 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940196 AND b.tag_id = 930028 AND b.is_deleted = 0
WHERE d.id = 920098 AND BINARY d.dish_name = BINARY '肉夹馍' AND d.is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940197 AND a.tag_id = 930009 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940198 AND b.tag_id = 930005 AND b.is_deleted = 0
WHERE d.id = 920099 AND BINARY d.dish_name = BINARY '鲜肉小馄饨' AND d.is_deleted = 0;
UPDATE dish SET category = 1
WHERE id = 920100 AND BINARY dish_name = BINARY '牛肉煎饼' AND category = 2 AND is_deleted = 0;
INSERT INTO demo_tag_repair SELECT d.id FROM dish d
JOIN dish_tag a ON a.dish_id = d.id AND a.id = 940199 AND a.tag_id = 930010 AND a.is_deleted = 0
JOIN dish_tag b ON b.dish_id = d.id AND b.id = 940200 AND b.tag_id = 930012 AND b.is_deleted = 0
WHERE d.id = 920100 AND BINARY d.dish_name = BINARY '牛肉煎饼' AND d.is_deleted = 0;
DELETE dt FROM dish_tag dt JOIN demo_tag_repair r ON r.dish_id = dt.dish_id
WHERE dt.id IN (940001 + 2 * (r.dish_id - 920001), 940002 + 2 * (r.dish_id - 920001));
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920001 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920001 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920002 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920003 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920004 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920005 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920005 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920006 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920007 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920008 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920009 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920009 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920010 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920011 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920012 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920013 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920013 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920015 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920017 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920017 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920018 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930019 FROM demo_tag_repair r JOIN tag t ON t.id = 930019 AND t.is_deleted = 0
WHERE r.dish_id = 920021 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930019 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920021 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920022 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920025 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920029 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920030 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920031 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920032 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920033 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920033 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930021 FROM demo_tag_repair r JOIN tag t ON t.id = 930021 AND t.is_deleted = 0
WHERE r.dish_id = 920035 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930021 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930022 FROM demo_tag_repair r JOIN tag t ON t.id = 930022 AND t.is_deleted = 0
WHERE r.dish_id = 920037 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930022 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920037 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930022 FROM demo_tag_repair r JOIN tag t ON t.id = 930022 AND t.is_deleted = 0
WHERE r.dish_id = 920038 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930022 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930022 FROM demo_tag_repair r JOIN tag t ON t.id = 930022 AND t.is_deleted = 0
WHERE r.dish_id = 920039 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930022 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920041 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920041 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920042 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920043 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920044 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920045 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920046 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920049 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920049 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920051 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920052 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930019 FROM demo_tag_repair r JOIN tag t ON t.id = 930019 AND t.is_deleted = 0
WHERE r.dish_id = 920053 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930019 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920053 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920054 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930023 FROM demo_tag_repair r JOIN tag t ON t.id = 930023 AND t.is_deleted = 0
WHERE r.dish_id = 920055 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930023 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920056 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920057 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930022 FROM demo_tag_repair r JOIN tag t ON t.id = 930022 AND t.is_deleted = 0
WHERE r.dish_id = 920058 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930022 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930021 FROM demo_tag_repair r JOIN tag t ON t.id = 930021 AND t.is_deleted = 0
WHERE r.dish_id = 920059 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930021 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930022 FROM demo_tag_repair r JOIN tag t ON t.id = 930022 AND t.is_deleted = 0
WHERE r.dish_id = 920059 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930022 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920060 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920061 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920062 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920063 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930019 FROM demo_tag_repair r JOIN tag t ON t.id = 930019 AND t.is_deleted = 0
WHERE r.dish_id = 920064 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930019 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930019 FROM demo_tag_repair r JOIN tag t ON t.id = 930019 AND t.is_deleted = 0
WHERE r.dish_id = 920065 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930019 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920065 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920066 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930018 FROM demo_tag_repair r JOIN tag t ON t.id = 930018 AND t.is_deleted = 0
WHERE r.dish_id = 920067 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930018 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920069 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920069 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920070 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920072 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920073 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930016 FROM demo_tag_repair r JOIN tag t ON t.id = 930016 AND t.is_deleted = 0
WHERE r.dish_id = 920075 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930016 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920076 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920077 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930020 FROM demo_tag_repair r JOIN tag t ON t.id = 930020 AND t.is_deleted = 0
WHERE r.dish_id = 920079 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930020 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930021 FROM demo_tag_repair r JOIN tag t ON t.id = 930021 AND t.is_deleted = 0
WHERE r.dish_id = 920080 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930021 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920081 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920085 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930023 FROM demo_tag_repair r JOIN tag t ON t.id = 930023 AND t.is_deleted = 0
WHERE r.dish_id = 920086 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930023 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930023 FROM demo_tag_repair r JOIN tag t ON t.id = 930023 AND t.is_deleted = 0
WHERE r.dish_id = 920089 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930023 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920089 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930023 FROM demo_tag_repair r JOIN tag t ON t.id = 930023 AND t.is_deleted = 0
WHERE r.dish_id = 920092 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930023 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920093 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930008 FROM demo_tag_repair r JOIN tag t ON t.id = 930008 AND t.is_deleted = 0
WHERE r.dish_id = 920097 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930008 AND x.is_deleted = 0);
INSERT INTO dish_tag (dish_id, tag_id)
SELECT r.dish_id, 930017 FROM demo_tag_repair r JOIN tag t ON t.id = 930017 AND t.is_deleted = 0
WHERE r.dish_id = 920100 AND NOT EXISTS (SELECT 1 FROM dish_tag x
  WHERE x.dish_id = r.dish_id AND x.tag_id = 930017 AND x.is_deleted = 0);
DROP TEMPORARY TABLE demo_tag_repair;
COMMIT;
