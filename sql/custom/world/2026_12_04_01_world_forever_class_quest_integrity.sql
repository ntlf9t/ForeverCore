-- Audited Forever class quests against the live world data and zhCN client.
-- Adds deterministic integrity fixes only. Summoned ritual NPCs are deliberately not spawned statically.
-- Safe to run again.

START TRANSACTION;

INSERT INTO `quest_template_addon` (`ID`, `AllowableClasses`) VALUES
(80455, 8),
(84332, 2),
(99187, 2)
ON DUPLICATE KEY UPDATE
`AllowableClasses` = VALUES(`AllowableClasses`);

-- Justice and Retribution requires the charged mount spirit item (276784),
-- not creature 276783 (Swift White Ram).
UPDATE `quest_objectives`
SET `ObjectID` = 276784
WHERE `ID` = 90971854 AND `QuestID` = 97185 AND `ObjectID` = 276783;

DROP TEMPORARY TABLE IF EXISTS `tmp_class_quest_locale`;
CREATE TEMPORARY TABLE `tmp_class_quest_locale` (
  `ID` INT UNSIGNED NOT NULL PRIMARY KEY,
  `LogTitle` MEDIUMTEXT NOT NULL
) ENGINE=InnoDB;
INSERT INTO `tmp_class_quest_locale` (`ID`, `LogTitle`) VALUES
(3111, '雕文符号'),
(78088, '怪异的神器'),
(78092, '必毁无疑'),
(78261, '谢尔索斯号角'),
(78270, '地精开锁器'),
(78307, '谢尔索斯号角'),
(78676, '波斯卡之眼'),
(78699, '波斯卡之眼'),
(79365, '双翼之风'),
(79366, '听从我的呼唤'),
(79442, '风暴武器'),
(79939, '破碎的锤子'),
(80453, '最佳方案'),
(80454, '最后一滴'),
(80455, '等待时机'),
(81762, '寥寥喜讯'),
(81764, '神秘的商人'),
(81765, '艾尔利克，白银之手圣骑士'),
(81924, '守护者的智慧'),
(84204, '最后的奖励'),
(84318, '噢！'),
(84332, '塔恩的感激'),
(90789, '鳞须'),
(94778, '神圣恩典'),
(94823, '迷惑闪光'),
(94971, '圣骑士的坐骑'),
(96135, '听从我的呼唤'),
(96438, '玛诺洛克集会的战斗'),
(96784, '伪装大师'),
(97022, '向丹妮莎报到'),
(97179, '收集材料'),
(97180, '奥特的杰作'),
(97182, '复仇的祭品'),
(97183, '被祝福的奥金马铠'),
(97184, '预言水晶球'),
(97185, '审判和救赎'),
(97186, '法力充能的马饲料'),
(97411, '热心的建议'),
(97412, '小小的补偿'),
(97413, '告别安泰恩'),
(97414, '最后的奖励'),
(97448, '小小的补偿'),
(97449, '告别安泰恩'),
(97450, '最后的奖励'),
(99187, '提尔的圣物匣');

INSERT INTO `quest_template_locale` (`ID`, `locale`, `LogTitle`, `VerifiedBuild`)
SELECT `ID`, 'zhCN', `LogTitle`, 71139 FROM `tmp_class_quest_locale`
ON DUPLICATE KEY UPDATE
`LogTitle` = IF(`quest_template_locale`.`LogTitle` IS NULL OR `quest_template_locale`.`LogTitle` = '',
                VALUES(`LogTitle`), `quest_template_locale`.`LogTitle`),
`VerifiedBuild` = GREATEST(`quest_template_locale`.`VerifiedBuild`, 71139);

DROP TEMPORARY TABLE `tmp_class_quest_locale`;

DROP TEMPORARY TABLE IF EXISTS `tmp_class_creature_locale`;
CREATE TEMPORARY TABLE `tmp_class_creature_locale` (
  `entry` INT UNSIGNED NOT NULL PRIMARY KEY,
  `Name` MEDIUMTEXT NOT NULL
) ENGINE=InnoDB;
INSERT INTO `tmp_class_creature_locale` (`entry`, `Name`) VALUES
(205729, '博尔顿·影图腾'),
(211022, '欧文·萨德'),
(211033, '加里昂·温德尔'),
(218160, '证道者艾奥纳斯'),
(221575, '艾尔利克'),
(221985, '提尔西乌斯'),
(228619, '奥萨斯'),
(230317, '莫克瓦尔'),
(230319, '德莉亚娜'),
(246349, '布雷顿·萨缪尔斯'),
(246378, '丹妮莎·莫尔'),
(246393, '乔林·克罗格'),
(248415, '托德林·铁刃'),
(248755, '卢米娜·风歌'),
(248840, '特雷文·罗尔'),
(251166, '小型大地显灵'),
(252373, '阿纳塔玛斯·以太风'),
(255853, '乌尔森德里斯'),
(257446, '提奥·锤啸'),
(257597, '布鲁格斯·燃焰'),
(257648, '塔尼斯·桤木'),
(257655, '亡灵卫兵比尔穆斯'),
(257663, '亡灵卫兵法甘'),
(257808, '布拉迪尔·灰烬斗篷'),
(258043, '诺里克·洛克塞恩'),
(258113, '英格丽德·邓瓦尔'),
(258203, '赫芙达娜·萨恩格伦'),
(258785, '大祭司米姆斯'),
(259023, '维里克·雷锤'),
(259611, '亡灵卫兵巴尔德伦'),
(259620, '卢米娜·风歌'),
(259649, '乌尔瑞克·霜幕'),
(260093, '加伦·拉戈'),
(266847, '阿纳斯塔西娅·米勒'),
(268592, '奥拉里安·疾焰'),
(270459, '阿尔菲娜·夜凝'),
(272054, '赛琳南的化身'),
(276110, '哀伤骑士');

INSERT INTO `creature_template_locale` (`entry`, `locale`, `Name`, `NameAlt`, `Title`, `TitleAlt`, `VerifiedBuild`)
SELECT `entry`, 'zhCN', `Name`, '', '', '', 71139 FROM `tmp_class_creature_locale`
ON DUPLICATE KEY UPDATE
`Name` = IF(`creature_template_locale`.`Name` IS NULL OR `creature_template_locale`.`Name` = '',
            VALUES(`Name`), `creature_template_locale`.`Name`),
`VerifiedBuild` = GREATEST(`creature_template_locale`.`VerifiedBuild`, 71139);

DROP TEMPORARY TABLE `tmp_class_creature_locale`;

DROP TEMPORARY TABLE IF EXISTS `tmp_class_gameobject_locale`;
CREATE TEMPORARY TABLE `tmp_class_gameobject_locale` (
  `entry` INT UNSIGNED NOT NULL PRIMARY KEY,
  `name` MEDIUMTEXT NOT NULL
) ENGINE=InnoDB;
INSERT INTO `tmp_class_gameobject_locale` (`entry`, `name`) VALUES
(409289, '奇怪的宝珠'),
(409311, '玛诺洛斯之矛'),
(410369, '秘密投递点'),
(423703, '破碎的战锤'),
(462236, '神秘宝箱'),
(566037, '烧焦的遗骸'),
(619896, '被遗忘的神龛'),
(656157, '辛迪加提箱');

INSERT INTO `gameobject_template_locale` (`entry`, `locale`, `name`, `castBarCaption`, `unk1`, `VerifiedBuild`)
SELECT `entry`, 'zhCN', `name`, '', '', 71139 FROM `tmp_class_gameobject_locale`
ON DUPLICATE KEY UPDATE
`name` = IF(`gameobject_template_locale`.`name` IS NULL OR `gameobject_template_locale`.`name` = '',
            VALUES(`name`), `gameobject_template_locale`.`name`),
`VerifiedBuild` = GREATEST(`gameobject_template_locale`.`VerifiedBuild`, 71139);

DROP TEMPORARY TABLE `tmp_class_gameobject_locale`;

-- Copy completion prompts only where the English quest title and full description match.
DROP TEMPORARY TABLE IF EXISTS `tmp_class_request_dialog_copy`;
CREATE TEMPORARY TABLE `tmp_class_request_dialog_copy` (
  `target_id` INT UNSIGNED NOT NULL PRIMARY KEY,
  `source_id` INT UNSIGNED NOT NULL
) ENGINE=InnoDB;
INSERT INTO `tmp_class_request_dialog_copy` (`target_id`, `source_id`) VALUES
(8041,8042),(8045,8046),(8049,8050),(8101,8102),(8106,8107),(8110,8111),(8116,8117),
(8141,8142),(8145,8146),(94505,96),(97414,9007),(97450,8999);

INSERT INTO `quest_request_items` (`ID`, `CompletionText`, `VerifiedBuild`)
SELECT c.`target_id`, s.`CompletionText`, s.`VerifiedBuild`
FROM `tmp_class_request_dialog_copy` c
JOIN `quest_request_items` s ON s.`ID` = c.`source_id`
ON DUPLICATE KEY UPDATE
`CompletionText` = IF(`quest_request_items`.`CompletionText` IS NULL OR `quest_request_items`.`CompletionText` = '',
                      VALUES(`CompletionText`), `quest_request_items`.`CompletionText`);

INSERT INTO `quest_request_items_locale` (`ID`, `locale`, `CompletionText`, `VerifiedBuild`)
SELECT c.`target_id`, s.`locale`, s.`CompletionText`, s.`VerifiedBuild`
FROM `tmp_class_request_dialog_copy` c
JOIN `quest_request_items_locale` s ON s.`ID` = c.`source_id` AND s.`locale` = 'zhCN'
ON DUPLICATE KEY UPDATE
`CompletionText` = IF(`quest_request_items_locale`.`CompletionText` IS NULL OR `quest_request_items_locale`.`CompletionText` = '',
                      VALUES(`CompletionText`), `quest_request_items_locale`.`CompletionText`);

DROP TEMPORARY TABLE `tmp_class_request_dialog_copy`;

DROP TEMPORARY TABLE IF EXISTS `tmp_class_reward_dialog_copy`;
CREATE TEMPORARY TABLE `tmp_class_reward_dialog_copy` (
  `target_id` INT UNSIGNED NOT NULL PRIMARY KEY,
  `source_id` INT UNSIGNED NOT NULL
) ENGINE=InnoDB;
INSERT INTO `tmp_class_reward_dialog_copy` (`target_id`, `source_id`) VALUES
(84204,9007),(94505,96),(97414,9007),(97450,8999);

INSERT INTO `quest_offer_reward` (`ID`, `RewardText`, `VerifiedBuild`)
SELECT c.`target_id`, s.`RewardText`, s.`VerifiedBuild`
FROM `tmp_class_reward_dialog_copy` c
JOIN `quest_offer_reward` s ON s.`ID` = c.`source_id`
ON DUPLICATE KEY UPDATE
`RewardText` = IF(`quest_offer_reward`.`RewardText` IS NULL OR `quest_offer_reward`.`RewardText` = '',
                  VALUES(`RewardText`), `quest_offer_reward`.`RewardText`);

INSERT INTO `quest_offer_reward_locale` (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
SELECT c.`target_id`, s.`locale`, s.`RewardText`, s.`VerifiedBuild`
FROM `tmp_class_reward_dialog_copy` c
JOIN `quest_offer_reward_locale` s ON s.`ID` = c.`source_id` AND s.`locale` = 'zhCN'
ON DUPLICATE KEY UPDATE
`RewardText` = IF(`quest_offer_reward_locale`.`RewardText` IS NULL OR `quest_offer_reward_locale`.`RewardText` = '',
                  VALUES(`RewardText`), `quest_offer_reward_locale`.`RewardText`);

DROP TEMPORARY TABLE `tmp_class_reward_dialog_copy`;

COMMIT;
