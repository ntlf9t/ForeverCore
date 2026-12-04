-- Rowe's gossip hello supplies talk credit. Without the objective, 6402
-- completes at Marshal Maxwell as soon as the player accepts it.
DELETE FROM `quest_objectives` WHERE `QuestID` = 6402 AND `ID` = 90064020;
INSERT INTO `quest_objectives`
    (`ID`, `QuestID`, `Type`, `Order`, `StorageIndex`, `ObjectID`, `Amount`, `Description`)
VALUES (90064020, 6402, 3, 0, 0, 17804, 1, 'Speak with Squire Rowe');

DELETE FROM `quest_objectives_locale` WHERE `QuestId` = 6402 AND `ID` = 90064020 AND `locale` IN ('zhCN', 'zhTW');
INSERT INTO `quest_objectives_locale` (`ID`, `locale`, `QuestId`, `StorageIndex`, `Description`)
VALUES (90064020, 'zhCN', 6402, 0, '与侍卫洛文交谈'), (90064020, 'zhTW', 6402, 0, '與侍衛洛文交談');

UPDATE `quest_template` SET `AreaDescription` = 'Reginald''s March' WHERE `ID` = 6403;
UPDATE `quest_template_locale` SET `AreaDescription` = '雷吉纳德·温德索尔的征讨' WHERE `ID` = 6403 AND `locale` = 'zhCN';

-- Turn-ins: Rowe at the city gate, Bolvar in Stormwind Keep (not the
-- Elwynn Forest map), and Haleh on the upper ledge in Winterspring.
UPDATE `quest_poi` SET `QuestObjectID` = 17804 WHERE `QuestID` = 6402 AND `ObjectiveIndex` = -1;
UPDATE `quest_poi` SET `QuestObjectID` = 1748, `UiMapID` = 1453 WHERE `QuestID` = 6403 AND `ObjectiveIndex` = -1;
UPDATE `quest_poi` SET `QuestObjectID` = 10929 WHERE `QuestID` IN (6501, 6502) AND `ObjectiveIndex` = -1;

UPDATE `quest_poi_points` AS p JOIN `quest_poi` AS q USING (`QuestID`, `Idx1`)
SET p.`X` = CASE q.`QuestID` WHEN 6402 THEN -9042 WHEN 6403 THEN -8440 ELSE 6110 END,
    p.`Y` = CASE q.`QuestID` WHEN 6402 THEN 434 WHEN 6403 THEN 329 ELSE -4189 END,
    p.`Z` = CASE q.`QuestID` WHEN 6402 THEN 93 WHEN 6403 THEN 123 ELSE 850 END
WHERE q.`QuestID` IN (6402, 6403, 6501, 6502) AND q.`ObjectiveIndex` = -1 AND p.`Idx2` = 0;

-- Distinct from the turn-in blobs: talk to Rowe, or loot Drakkisath's blood.
DELETE FROM `quest_poi_points` WHERE `QuestID` IN (6402, 6502) AND `Idx1` = 1;
DELETE FROM `quest_poi` WHERE `QuestID` IN (6402, 6502) AND `BlobIndex` = 0 AND `Idx1` = 1;
INSERT INTO `quest_poi`
    (`QuestID`, `BlobIndex`, `Idx1`, `ObjectiveIndex`, `QuestObjectiveID`, `QuestObjectID`, `MapID`, `UiMapID`, `Flags`)
VALUES (6402, 0, 1, 0, 90064020, 17804, 0, 1453, 1),
       (6502, 0, 1, 4, 90065024, 16663, 229, 250, 1);
INSERT INTO `quest_poi_points` (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`)
VALUES (6402, 1, 0, -9042, 434, 93), (6502, 1, 0, 36, -286, 111);
