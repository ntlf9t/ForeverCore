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

-- The existing final-gossip action list sets QUEST_FLAGS_COMPLETION_EVENT
-- first. Credit the talk-to objective immediately afterwards, allowing
-- CanCompleteQuest to see both the event and objective as complete.
UPDATE `smart_scripts`
SET `link` = 2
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
     '', 153, 0, 0,
     0, 0, 0, 0,
     0, '', 7, 0,
     0, 0, 0, '',
     0, 0, 0, 0, 'Kharan - On linked final gossip - Credit quest 4001 talk objective');

-- Kharan is faction 35 and hostile to Horde, but this prison NPC must still
-- open the quest gossip from the other side of the bars. Missing this flag
-- makes GetNPCIfCanInteractWith reject the hello packet before gossip loads.
UPDATE `creature_template_difficulty`
SET `StaticFlags5` = `StaticFlags5` | 0x100
WHERE `Entry` = 9021;
