-- 问卷自由描述（agent 总结忌口用）
-- V1.0.0 初始建表已包含 free_text；本脚本用于老库升级，重复执行安全。
USE `what_to_eat`;

SET @col_exists = (
  SELECT COUNT(*) FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = 'what_to_eat' AND TABLE_NAME = 'preference' AND COLUMN_NAME = 'free_text'
);
SET @sql = IF(@col_exists = 0,
  'ALTER TABLE `preference` ADD COLUMN `free_text` varchar(500) DEFAULT NULL COMMENT ''自由描述（agent 总结忌口用）'' AFTER `questionnaire_version`',
  'SELECT 1'
);
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
