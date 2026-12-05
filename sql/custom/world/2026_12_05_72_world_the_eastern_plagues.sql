-- Quest 6185: EG Link 1.60.1.71139 identifies the three SI:7 insignia objectives
-- as 383588-383590 in slots 0-2. Apply with the companion characters migration while offline.
UPDATE `quest_objectives`
SET `ID` = 383588 + (`ID` - 90061854), `Order` = `StorageIndex` - 4,
    `StorageIndex` = `StorageIndex` - 4, `VerifiedBuild` = 71139
WHERE `QuestID` = 6185 AND `Type` = 1 AND (`ID`, `ObjectID`, `StorageIndex`) IN
    ((90061854,16003,4),(90061855,16001,5),(90061856,16002,6));

UPDATE `quest_poi` p JOIN `quest_objectives` o ON o.`QuestID` = p.`QuestID` AND o.`ObjectID` = p.`QuestObjectID`
SET p.`QuestObjectiveID` = o.`ID`, p.`ObjectiveIndex` = o.`Order`
WHERE p.`QuestID` = 6185 AND o.`Type` = 1 AND p.`QuestObjectiveID` BETWEEN 90061854 AND 90061856;

-- Keep the real exploration objective and its saved flag in slot 3. Show where
-- to enter the 35-yard sphere from AreaTrigger.db2 (2726), not another corpse.
INSERT INTO `quest_poi` (`QuestID`,`Idx1`,`ObjectiveIndex`,`QuestObjectiveID`,`QuestObjectID`,`MapID`,`UiMapID`,`Flags`)
SELECT 6185,1,3,385520,2726,0,1423,1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_poi` WHERE `QuestID` = 6185 AND `BlobIndex` = 0 AND `Idx1` = 1);
INSERT INTO `quest_poi_points` (`QuestID`,`Idx1`,`Idx2`,`X`,`Y`,`Z`)
SELECT 6185,1,0,1869,-3223,123 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM `quest_poi_points` WHERE `QuestID` = 6185 AND `Idx1` = 1 AND `Idx2` = 0);

UPDATE `quest_template` SET `AreaDescription` = `QuestCompletionLog`, `QuestCompletionLog` = ''
WHERE `ID` = 6185 AND COALESCE(`AreaDescription`, '') = '' AND `QuestCompletionLog` = 'The Blightcaller Uncovered';
UPDATE `quest_objectives` SET `Description` = 'The Blightcaller Uncovered'
WHERE `QuestID` = 6185 AND `ID` = 385520 AND COALESCE(`Description`, '') = '';
INSERT INTO `quest_objectives_locale` (`ID`,`locale`,`QuestId`,`StorageIndex`,`Description`)
SELECT 385520,'zhCN',6185,3,`AreaDescription` FROM `quest_template_locale`
WHERE `ID` = 6185 AND `locale` = 'zhCN' AND `AreaDescription` <> ''
ON DUPLICATE KEY UPDATE `Description` = IF(COALESCE(`quest_objectives_locale`.`Description`, '') = '', VALUES(`Description`), `quest_objectives_locale`.`Description`);
