-- Restore the eleven profession quest ids advertised by the Forever client/Wowhead.
-- Each new id is a one-to-one duplicate of the live Classic variant named below.
-- The client QuestV2 records for seven of these ids already have the same unique-bit
-- as their source quest; the remaining three are Stranglethorn fishing event quests.
-- Safe to run again.

START TRANSACTION;

DROP TEMPORARY TABLE IF EXISTS `tmp_forever_profession_quest_alias`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_alias` (
  `new_id` INT UNSIGNED NOT NULL PRIMARY KEY,
  `source_id` INT UNSIGNED NOT NULL,
  `comment` VARCHAR(64) NOT NULL,
  UNIQUE KEY `uk_source` (`source_id`)
) ENGINE=InnoDB;
INSERT INTO `tmp_forever_profession_quest_alias` (`new_id`,`source_id`,`comment`) VALUES
(80241,2758,'The Origins of Smithing'),
(82656,2856,'Wild Leather Vest (Horde)'),
(82657,2849,'Wild Leather Vest (Alliance)'),
(82662,5284,'The Way of the Weaponsmith (Alliance)'),
(82665,5302,'The Way of the Weaponsmith (Horde)'),
(85712,5301,'The Art of the Armorsmith (Horde)'),
(85713,5283,'The Art of the Armorsmith (Alliance)'),
(8869,5305,'Sweet Serenity alias'),
(97065,8221,'Rare Fish - Keefer''s Angelfish'),
(97066,8225,'Rare Fish - Brownell''s Blue Striped Racer'),
(97067,8224,'Rare Fish - Dezian Queenfish');

DROP TEMPORARY TABLE IF EXISTS `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_template`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_template` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_template` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_template` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_template_addon`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_template_addon` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_template_addon` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_template_addon` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_template_classic_level`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_template_classic_level` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_template_classic_level` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_template_classic_level` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_classic_level`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_classic_level` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_classic_level` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_classic_level` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_classic_money`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_classic_money` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_classic_money` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_classic_money` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_template_locale`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_template_locale` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_template_locale` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_template_locale` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_details`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_details` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_details` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_details` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_request_items`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_request_items` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_request_items` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_request_items` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_request_items_locale`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_request_items_locale` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_request_items_locale` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_request_items_locale` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_offer_reward`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_offer_reward` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_offer_reward` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_offer_reward` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_offer_reward_locale`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_offer_reward_locale` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`ID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`ID`
SET s.`ID`=a.`new_id`;
DELETE q FROM `quest_offer_reward_locale` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`ID`;
INSERT INTO `quest_offer_reward_locale` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_objectives`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_objectives` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`QuestID`;
DROP TEMPORARY TABLE IF EXISTS `tmp_forever_profession_objective_map`;
CREATE TEMPORARY TABLE `tmp_forever_profession_objective_map` (
  `old_id` INT UNSIGNED NOT NULL PRIMARY KEY,
  `new_id` INT UNSIGNED NOT NULL UNIQUE
) ENGINE=InnoDB;
INSERT INTO `tmp_forever_profession_objective_map`
SELECT s.`ID`, a.`new_id` * 100 + s.`Order`
FROM `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`QuestID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`QuestID`
JOIN `tmp_forever_profession_objective_map` m ON m.`old_id`=s.`ID`
SET s.`ID`=m.`new_id`, s.`QuestID`=a.`new_id`;
DELETE q FROM `quest_objectives` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`QuestID`;
INSERT INTO `quest_objectives` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_poi`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_poi` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`QuestID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`QuestID`
LEFT JOIN `tmp_forever_profession_objective_map` m ON m.`old_id`=s.`QuestObjectiveID`
SET s.`QuestID`=a.`new_id`, s.`QuestObjectiveID`=COALESCE(m.`new_id`,s.`QuestObjectiveID`);
DELETE q FROM `quest_poi` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`QuestID`;
INSERT INTO `quest_poi` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `quest_poi_points`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `quest_poi_points` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`QuestID`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`QuestID`
SET s.`QuestID`=a.`new_id`;
DELETE q FROM `quest_poi_points` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`QuestID`;
INSERT INTO `quest_poi_points` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `creature_queststarter`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `creature_queststarter` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`quest`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`quest`
SET s.`quest`=a.`new_id`;
DELETE q FROM `creature_queststarter` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`quest`;
INSERT INTO `creature_queststarter` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `creature_questender`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `creature_questender` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`quest`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`quest`
SET s.`quest`=a.`new_id`;
DELETE q FROM `creature_questender` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`quest`;
INSERT INTO `creature_questender` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `gameobject_queststarter`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `gameobject_queststarter` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`quest`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`quest`
SET s.`quest`=a.`new_id`;
DELETE q FROM `gameobject_queststarter` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`quest`;
INSERT INTO `gameobject_queststarter` SELECT * FROM `tmp_forever_profession_quest_stage`;

DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
CREATE TEMPORARY TABLE `tmp_forever_profession_quest_stage` LIKE `gameobject_questender`;
INSERT INTO `tmp_forever_profession_quest_stage` SELECT q.* FROM `gameobject_questender` q
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=q.`quest`;
UPDATE `tmp_forever_profession_quest_stage` s
JOIN `tmp_forever_profession_quest_alias` a ON a.`source_id`=s.`quest`
SET s.`quest`=a.`new_id`;
DELETE q FROM `gameobject_questender` q JOIN `tmp_forever_profession_quest_alias` a ON a.`new_id`=q.`quest`;
INSERT INTO `gameobject_questender` SELECT * FROM `tmp_forever_profession_quest_stage`;

-- The relearn menu exposes a Wild Leather recipe after either the original or
-- client-advertised quest id has been completed.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId`=15
  AND (`SourceGroup`,`SourceEntry`,`SourceId`) IN ((1964,7,0),(1965,4,0))
  AND `ElseGroup`=1
  AND `ConditionTypeOrReference` IN (7,8)
  AND `ConditionValue1` IN (165,2856,2849,82656,82657);
INSERT INTO `conditions`
(`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,
 `ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,
 `NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
VALUES
(15,1964,7,0,1,7,0,165,200,0,0,0,0,'','Forever Wild Leather Vest alias skill gate'),
(15,1964,7,0,1,8,0,82656,0,0,0,0,0,'','Forever Wild Leather Vest alias completion'),
(15,1965,4,0,1,7,0,165,200,0,0,0,0,'','Forever Wild Leather Vest alias skill gate'),
(15,1965,4,0,1,8,0,82657,0,0,0,0,0,'','Forever Wild Leather Vest alias completion');

DROP TEMPORARY TABLE `tmp_forever_profession_objective_map`;
DROP TEMPORARY TABLE `tmp_forever_profession_quest_stage`;
DROP TEMPORARY TABLE `tmp_forever_profession_quest_alias`;

COMMIT;
