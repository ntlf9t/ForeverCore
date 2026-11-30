-- 炉石传送表补充 type 字段（0=主城，1=地下城，2=团队副本，3=战场）
-- 旧版 Hearthstone_teleport 只有 team，没有 type，会导致 worldserver 启动后崩溃。
SET @has_type := (
  SELECT COUNT(*)
  FROM information_schema.COLUMNS
  WHERE TABLE_SCHEMA = 'world'
    AND TABLE_NAME = 'Hearthstone_teleport'
    AND COLUMN_NAME = 'type'
);

SET @ddl := IF(
  @has_type = 0,
  'ALTER TABLE world.Hearthstone_teleport ADD COLUMN type TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT ''0=主城, 1=地下城, 2=团队副本, 3=战场'' AFTER team',
  'SELECT 1'
);

PREPARE stmt FROM @ddl;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
