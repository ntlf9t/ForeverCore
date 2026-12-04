-- Strange Sources (4842) had two type-10 objectives sharing storage index 0.
-- Keep the live objective (385518), which carries the client's real trigger ID.
DELETE FROM `quest_objectives_locale`
WHERE `ID` = 90048420
  AND `QuestId` = 4842;

DELETE FROM `quest_objectives`
WHERE `ID` = 90048420
  AND `QuestID` = 4842
  AND `Type` = 10
  AND `ObjectID` = -1;

UPDATE `quest_objectives`
SET `Description` = 'Discover Darkwhisper Gorge'
WHERE `ID` = 385518
  AND `QuestID` = 4842
  AND `Type` = 10
  AND `ObjectID` = 2327;

INSERT INTO `quest_objectives_locale`
    (`ID`, `locale`, `QuestId`, `StorageIndex`, `Description`, `VerifiedBuild`)
VALUES
    (385518, 'zhCN', 4842, 0, '发现暗语峡谷', 0),
    (385518, 'zhTW', 4842, 0, '發現暗語峽谷', 0)
ON DUPLICATE KEY UPDATE
    `QuestId` = VALUES(`QuestId`),
    `StorageIndex` = VALUES(`StorageIndex`),
    `Description` = VALUES(`Description`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

-- The previous POI only pointed at Donova Snowden, the turn-in NPC. Add the
-- objective's own location at the center of AreaTrigger 2327.
DELETE FROM `quest_poi`
WHERE `QuestID` = 4842
  AND `QuestObjectiveID` = 385518;

DELETE FROM `quest_poi_points`
WHERE `QuestID` = 4842
  AND `Idx1` = 2;

INSERT INTO `quest_poi`
    (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`,
     `QuestObjectID`, `MapID`, `UiMapID`, `Priority`, `Flags`, `WorldEffectID`,
     `PlayerConditionID`, `NavigationPlayerConditionID`, `SpawnTrackingID`,
     `AlwaysAllowMergingBlobs`, `VerifiedBuild`)
VALUES
    (4842, 0, 2, 0, 385518, 0, 1, 1452, 0, 0, 0, 0, 0, 0, 0, 0);

INSERT INTO `quest_poi_points`
    (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`)
VALUES
    (4842, 2, 0, 5018.91, -4563.94, 851.75, 0);
