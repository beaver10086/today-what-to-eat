-- 问卷自由描述（agent 总结忌口用）
ALTER TABLE `preference`
    ADD COLUMN `free_text` varchar(500) NULL COMMENT '自由描述（agent 总结忌口用）' AFTER `questionnaire_version`;
