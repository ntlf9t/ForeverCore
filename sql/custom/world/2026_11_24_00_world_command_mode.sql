-- .mode help (cs_misc.cpp). Safe to run again.
INSERT INTO `command` (`name`, `help`) VALUES
('mode', 'Syntax: .mode [lone|leave|rebirth|visit|leavevisit|info]\n拜访命令：普通玩家仅能给自己添加或移除孤勇拜访者效果。')
ON DUPLICATE KEY UPDATE
  `help` = VALUES(`help`);
