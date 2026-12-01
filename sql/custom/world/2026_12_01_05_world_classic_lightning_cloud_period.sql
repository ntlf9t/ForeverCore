SET @sql := IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classic_spell_effect' AND COLUMN_NAME = 'apply_aura_period') = 0,
    'ALTER TABLE `classic_spell_effect` ADD COLUMN `apply_aura_period` int NOT NULL DEFAULT -1 AFTER `apply_aura`', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

REPLACE INTO `classic_spell_effect`
(`spell_id`,`effect_index`,`effect`,`apply_aura`,`apply_aura_period`,`misc_value`,`class_mask0`,`class_mask1`,`class_mask2`,`class_mask3`,`copy_targets_from`,`spell_name`) VALUES
(6535,1,27,3,3000,0,0,0,0,0,0,'Lightning Cloud');
