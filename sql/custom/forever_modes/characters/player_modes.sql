-- ============================================================
-- 模式系统：角色模式数据 + RBAC 权限
-- ============================================================
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS characters.character_modes (
  guid            INT UNSIGNED NOT NULL,
  chosen          TINYINT UNSIGNED NOT NULL DEFAULT 0,   -- 是否已选择过模式
  lone            TINYINT UNSIGNED NOT NULL DEFAULT 0,   -- 孤勇
  lone_damage     INT NOT NULL DEFAULT 0,                -- 孤勇增伤 %
  lone_health     INT NOT NULL DEFAULT 0,                -- 孤勇生命 %
  lone_taken      INT NOT NULL DEFAULT 0,                -- 孤勇承伤 %（负面）
  rebirths        INT UNSIGNED NOT NULL DEFAULT 0,       -- 重生次数
  rebirth_active  TINYINT UNSIGNED NOT NULL DEFAULT 0,   -- 当前是否在重生流程中
  legacy_given    TINYINT UNSIGNED NOT NULL DEFAULT 0,   -- 孤勇永久死亡遗产是否已发放
  lone_reward_given TINYINT UNSIGNED NOT NULL DEFAULT 0, -- 孤勇 60 级奖励是否已发放
  updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (guid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- RBAC：0.1.39 已占用 1002-1004（battletag / gm combatlog / deathrecap）
-- time=1000, bug=1001, battletag=1002, gm combatlog=1003, deathrecap=1004
-- mode=1005, dungeon=1006
INSERT INTO auth.rbac_permissions (Id, Name) VALUES (1001, 'Command: bug')
  ON DUPLICATE KEY UPDATE Name = VALUES(Name);
INSERT INTO auth.rbac_permissions (Id, Name) VALUES (1005, 'Command: mode')
  ON DUPLICATE KEY UPDATE Name = VALUES(Name);
INSERT INTO auth.rbac_permissions (Id, Name) VALUES (1006, 'Command: dungeon')
  ON DUPLICATE KEY UPDATE Name = VALUES(Name);
INSERT IGNORE INTO auth.rbac_linked_permissions (id, linkedId) VALUES
  (195, 1005), (196, 1005), (199, 1005),
  (199, 1000), (199, 1001), (199, 1006);

INSERT INTO world.command (name, help) VALUES
('mode', 'Syntax: .mode [lone|leave|rebirth|visit|leavevisit|info]\nvisit=进入孤勇位面；leavevisit=返回普通位面。')
ON DUPLICATE KEY UPDATE help = VALUES(help);

SELECT COUNT(*) AS table_ready FROM information_schema.tables
 WHERE table_schema='characters' AND table_name='character_modes';
