-- What Is Going On? (4001) completes by finishing Kharan's gossip chain.
-- The client displays "Information gathered from Kharan", but the server had
-- neither a talk-to objective nor a credit action for that objective.
DELETE FROM `quest_objectives`
WHERE `ID` = 90040010
  AND `QuestID` = 4001;

INSERT INTO `quest_objectives`
    (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`,
     `ConditionalAmount`, `Flags`, `Flags2`, `ProgressBarWeight`,
     `ParentObjectiveID`, `Visible`, `Description`, `VerifiedBuild`)
VALUES
    (90040010, 4001, 3, 0, 0, 9021, 1,
     0, 0, 0, 0,
     0, 1, 'Information gathered from Kharan', 0);

DELETE FROM `quest_objectives_locale`
WHERE `ID` = 90040010
  AND `QuestId` = 4001;

INSERT INTO `quest_objectives_locale`
    (`ID`, `locale`, `QuestId`, `StorageIndex`, `Description`, `VerifiedBuild`)
VALUES
    (90040010, 'zhCN', 4001, 0, '从卡兰那里收集情报', 0),
    (90040010, 'zhTW', 4001, 0, '從卡蘭那裡收集情報', 0);

-- Credit the talk-to objective before the existing final-gossip action list.
-- COMPLETION_EVENT must run last so the quest becomes complete only after all
-- objective data is stored and the client switches to the turn-in POI.
UPDATE `smart_scripts`
SET `action_type` = 153,
    `action_param1` = 0,
    `action_param2` = 0,
    `target_type` = 7,
    `comment` = 'Kharan - On final gossip - Credit quest 4001 talk objective',
    `link` = 2
WHERE `entryorguid` = 9021
  AND `source_type` = 0
  AND `id` = 1
  AND `event_type` = 61
  AND `action_type` = 80
  AND `action_param1` = 950000385;

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 9021
  AND `source_type` = 0
  AND `id` = 2;

INSERT INTO `smart_scripts`
    (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`,
     `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`,
     `event_param2`, `event_param3`, `event_param4`, `event_param5`,
     `event_param_string`, `action_type`, `action_param1`, `action_param2`,
     `action_param3`, `action_param4`, `action_param5`, `action_param6`,
     `action_param7`, `action_param_string`, `target_type`, `target_param1`,
     `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
     `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES
    (9021, 0, 2, 0, '', 61,
     0, 100, 0, 0,
     0, 0, 0, 0,
     '', 80, 950000385, 2,
     0, 0, 0, 0,
     0, '', 1, 0,
     0, 0, 0, '',
     0, 0, 0, 0, 'Kharan - On linked final gossip - Complete quest action list');

-- Give the newly-added talk-to objective a POI inside Blackrock Depths. The
-- existing POI remains the completion/turn-in point at Thrall.
DELETE FROM `quest_poi`
WHERE `QuestID` = 4001
  AND `QuestObjectiveID` = 90040010;

DELETE FROM `quest_poi_points`
WHERE `QuestID` = 4001
  AND `Idx1` = 1;

INSERT INTO `quest_poi`
    (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`,
     `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`, `WorldEffectID`,
     `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`,
     `AlwaysAllowMergingBlobs`, `VerifiedBuild`)
VALUES
    (4001, 0, 1, 0, 90040010, 9021, 230, 242, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO `quest_poi_points`
    (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`)
VALUES
    (4001, 1, 0, 418.04, -210.35, -64.99, 0);

-- Kharan is faction 35 and hostile to Horde, but this prison NPC must still
-- open the quest gossip from the other side of the bars. Missing this flag
-- makes GetNPCIfCanInteractWith reject the hello packet before gossip loads.
UPDATE `creature_template_difficulty`
SET `StaticFlags5` = `StaticFlags5` | 0x100
WHERE `Entry` = 9021;
