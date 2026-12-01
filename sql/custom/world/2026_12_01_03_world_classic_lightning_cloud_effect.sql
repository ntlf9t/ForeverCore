-- Classic 1.60: Lightning Cloud (6535) is an area direct-damage effect followed by a periodic-damage aura in vanilla.
-- The client reworked its second effect into an areatrigger whose 43486 create properties are not present in the client data.
CREATE TABLE IF NOT EXISTS `classic_spell_effect` (
  `spell_id` int unsigned NOT NULL,
  `effect_index` tinyint unsigned NOT NULL,
  `effect` smallint NOT NULL DEFAULT -1,
  `apply_aura` smallint unsigned NOT NULL,
  `apply_aura_period` int NOT NULL DEFAULT -1,
  `misc_value` int NOT NULL,
  `class_mask0` int unsigned NOT NULL,
  `class_mask1` int unsigned NOT NULL,
  `class_mask2` int unsigned NOT NULL,
  `class_mask3` int unsigned NOT NULL,
  `copy_targets_from` tinyint NOT NULL DEFAULT -1,
  `spell_name` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`effect_index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET @sql := IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classic_spell_effect' AND COLUMN_NAME = 'effect') = 0,
    'ALTER TABLE `classic_spell_effect` ADD COLUMN `effect` smallint NOT NULL DEFAULT -1 AFTER `effect_index`', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @sql := IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classic_spell_effect' AND COLUMN_NAME = 'apply_aura_period') = 0,
    'ALTER TABLE `classic_spell_effect` ADD COLUMN `apply_aura_period` int NOT NULL DEFAULT -1 AFTER `apply_aura`', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;
SET @sql := IF((SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'classic_spell_effect' AND COLUMN_NAME = 'copy_targets_from') = 0,
    'ALTER TABLE `classic_spell_effect` ADD COLUMN `copy_targets_from` tinyint NOT NULL DEFAULT -1 AFTER `class_mask3`', 'SELECT 1');
PREPARE stmt FROM @sql; EXECUTE stmt; DEALLOCATE PREPARE stmt;

REPLACE INTO `classic_spell_effect`
(`spell_id`,`effect_index`,`effect`,`apply_aura`,`apply_aura_period`,`misc_value`,`class_mask0`,`class_mask1`,`class_mask2`,`class_mask3`,`copy_targets_from`,`spell_name`) VALUES
(6535,1,27,3,3000,0,0,0,0,0,0,'Lightning Cloud');
