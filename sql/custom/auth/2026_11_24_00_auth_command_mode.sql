-- 允许普通玩家和管理员使用 .mode / .mode lone / .mode rebirth / .mode visit / .mode leavevisit
INSERT INTO `rbac_permissions` (`Id`, `Name`)
VALUES (1005, 'Command: mode')
ON DUPLICATE KEY UPDATE `Name` = VALUES(`Name`);

INSERT IGNORE INTO `rbac_linked_permissions` (`id`, `linkedId`) VALUES
(195, 1005),
(196, 1005),
(199, 1005);

INSERT INTO `command` (`name`, `help`) VALUES
('mode', 'Syntax: .mode [lone|leave|rebirth|visit|leavevisit|info]\n拜访命令：普通玩家仅能给自己添加或移除孤勇拜访者效果。')
ON DUPLICATE KEY UPDATE
  `help` = VALUES(`help`);
