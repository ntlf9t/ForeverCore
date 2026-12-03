SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `mod_professional_master` (
  `entry` INT UNSIGNED NOT NULL,
  `name` VARCHAR(64) NOT NULL,
  `skill_id` INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0 for combined mastery aura',
  `required_rank` INT UNSIGNED NOT NULL DEFAULT 300,
  `spell_id` INT UNSIGNED NOT NULL,
  `profession_group` TINYINT UNSIGNED NOT NULL COMMENT '1 secondary, 2 primary',
  `stamina_pct` FLOAT NOT NULL DEFAULT 0,
  `health_regen_per_5_seconds` FLOAT NOT NULL DEFAULT 0,
  `mana_regen_per_5_seconds` FLOAT NOT NULL DEFAULT 0,
  `damage_pct` FLOAT NOT NULL DEFAULT 0,
  `damage_taken_reduction_pct` FLOAT NOT NULL DEFAULT 0,
  `enabled` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`entry`),
  KEY `idx_profession_master_skill` (`skill_id`),
  UNIQUE KEY `uk_profession_master_spell` (`spell_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET @profession_master_rename_health = (
  SELECT IF(COUNT(*) > 0,
    'ALTER TABLE `mod_professional_master` RENAME COLUMN `health_regen_per_second` TO `health_regen_per_5_seconds`',
    'SELECT 1')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mod_professional_master'
    AND COLUMN_NAME = 'health_regen_per_second'
);
PREPARE profession_master_rename_health_statement FROM @profession_master_rename_health;
EXECUTE profession_master_rename_health_statement;
DEALLOCATE PREPARE profession_master_rename_health_statement;

SET @profession_master_rename_mana = (
  SELECT IF(COUNT(*) > 0,
    'ALTER TABLE `mod_professional_master` RENAME COLUMN `mana_regen_per_second` TO `mana_regen_per_5_seconds`',
    'SELECT 1')
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mod_professional_master'
    AND COLUMN_NAME = 'mana_regen_per_second'
);
PREPARE profession_master_rename_mana_statement FROM @profession_master_rename_mana;
EXECUTE profession_master_rename_mana_statement;
DEALLOCATE PREPARE profession_master_rename_mana_statement;

SET @profession_master_drop_unique = (
  SELECT IF(COUNT(*) > 0, 'DROP INDEX `uk_profession_master_skill` ON `mod_professional_master`',
    'SELECT 1')
  FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mod_professional_master'
    AND INDEX_NAME = 'uk_profession_master_skill'
);
PREPARE profession_master_drop_unique_statement FROM @profession_master_drop_unique;
EXECUTE profession_master_drop_unique_statement;
DEALLOCATE PREPARE profession_master_drop_unique_statement;

SET @profession_master_add_index = (
  SELECT IF(COUNT(*) = 0, 'CREATE INDEX `idx_profession_master_skill` ON `mod_professional_master` (`skill_id`)',
    'SELECT 1')
  FROM information_schema.STATISTICS
  WHERE TABLE_SCHEMA = DATABASE()
    AND TABLE_NAME = 'mod_professional_master'
    AND INDEX_NAME = 'idx_profession_master_skill'
);
PREPARE profession_master_add_index_statement FROM @profession_master_add_index;
EXECUTE profession_master_add_index_statement;
DEALLOCATE PREPARE profession_master_add_index_statement;

INSERT INTO `mod_professional_master`
(`entry`,`name`,`skill_id`,`required_rank`,`spell_id`,`profession_group`,
 `stamina_pct`,`health_regen_per_5_seconds`,`mana_regen_per_5_seconds`,`damage_pct`,`damage_taken_reduction_pct`,`enabled`) VALUES
(1,'烹饪大师',185,300,932001,1,1,5,5,0,0,1),
(2,'钓鱼大师',356,300,932002,1,1,5,5,0,0,1),
(3,'急救大师',129,300,932003,1,1,5,5,0,0,1),
(4,'附魔大师',333,300,932004,2,0,0,0,1,1,1),
(5,'工程学大师',202,300,932005,2,0,0,0,1,1,1),
(6,'草药学大师',182,300,932006,2,0,0,0,1,1,1),
(7,'制皮大师',165,300,932007,2,0,0,0,1,1,1),
(8,'裁缝大师',197,300,932008,2,0,0,0,1,1,1),
(9,'采矿大师',186,300,932009,2,0,0,0,1,1,1),
(10,'剥皮大师',393,300,932010,2,0,0,0,1,1,1),
(11,'炼金术大师',171,300,932011,2,0,0,0,1,1,1),
(12,'锻造大师',164,300,932012,2,0,0,0,1,1,1),
(1001,'副业宗师',0,300,932013,1,3,15,15,0,0,1),
(1002,'工匠宗师',0,300,932014,2,0,0,0,9,9,1)
ON DUPLICATE KEY UPDATE
  name=VALUES(name),
  skill_id=VALUES(skill_id),
  required_rank=VALUES(required_rank),
  spell_id=VALUES(spell_id),
  profession_group=VALUES(profession_group),
  stamina_pct=VALUES(stamina_pct),
  health_regen_per_5_seconds=VALUES(health_regen_per_5_seconds),
  mana_regen_per_5_seconds=VALUES(mana_regen_per_5_seconds),
  damage_pct=VALUES(damage_pct),
  damage_taken_reduction_pct=VALUES(damage_taken_reduction_pct),
  enabled=VALUES(enabled);
