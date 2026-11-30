-- Keep the Fordring quest chain and its classic Stratholme painting objective consistent.
UPDATE `quest_template`
SET `RewardNextQuest` = 5848
WHERE `ID` = 5846;

UPDATE `quest_template`
SET `RewardNextQuest` = 5861
WHERE `ID` = 5848;

UPDATE `quest_template_addon`
SET `PrevQuestID` = 5845
WHERE `ID` = 5846;

UPDATE `quest_template_addon`
SET `PrevQuestID` = 5846
WHERE `ID` = 5848;

DELETE FROM `creature_queststarter`
WHERE `quest` IN (5846, 5848, 5944) AND `id` IN (1842, 1855, 11936);

INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(1855, 5846, 0),
(11936, 5848, 0),
(1842, 5944, 0);

DELETE FROM `creature_questender`
WHERE `quest` IN (5846, 5848, 5944) AND `id` IN (1855, 11936, 12126);

INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(11936, 5846, 0),
(1855, 5848, 0),
(1855, 5944, 0),
(12126, 5944, 0);

DELETE FROM `quest_objectives`
WHERE `QuestID` = 5848 AND `ObjectID` = 14679;

INSERT INTO `quest_objectives`
    (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `ConditionalAmount`,
     `Flags`, `Flags2`, `ProgressBarWeight`, `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
VALUES
    (90058484, 5848, 1, 4, 4, 14679, 1, 0, 0, 0, 0, 0, 1, '', 0);

DELETE FROM `gameobject_loot_template`
WHERE `Entry` = 14300 AND `ItemType` = 0 AND `Item` = 14679;

INSERT INTO `gameobject_loot_template`
    (`Entry`, `ItemType`, `Item`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`,
     `MinCount`, `MaxCount`, `Comment`)
VALUES
    (14300, 0, 14679, 100, 1, 1, 0, 1, 1, 'Fordring painting - quest 5848');

DELETE FROM `gameobject_questitem`
WHERE `GameObjectEntry` = 177287 AND `Idx` = 0 AND `ItemId` = 14679;

INSERT INTO `gameobject_questitem`
    (`GameObjectEntry`, `Idx`, `ItemId`, `VerifiedBuild`)
VALUES
    (177287, 0, 14679, 0);

-- Completing the full escort path is the authoritative fallback for the quest's completion event.
DELETE FROM `smart_scripts`
WHERE `entryorguid` = 1842 AND `source_type` = 0 AND `id` = 25;

INSERT INTO `smart_scripts`
    (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`,
     `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`,
     `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`,
     `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
     `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`,
     `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES
    (1842, 0, 25, 0, '', 40, 0, 100, 0, 32, 820018420, 0, 0, 0, '',
     152, 5944, 0, 0, 0, 0, 0, 0, '', 18, 80, 0, 0, 0, '', 0, 0, 0, 0,
     'Taelan Fordring - Complete In Dreams after reaching the escort destination');
