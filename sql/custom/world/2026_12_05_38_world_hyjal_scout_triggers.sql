-- QuestieDB's Forever quest traces record the tower at 53.66,33.48 and
-- the summit entrance at 84,33.49 on Mount Hyjal's map:
-- https://github.com/Questie/QuestieDB/blob/master/src/corrections/Forever/traces/foreverQuestTraces.lua
-- World positions come from the client map. The tower's upper floor, the
-- entrance terrain height and the 15-yard sphere radii are inferred.
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`)
SELECT s.`triggerId`,0,0,0,0,0
FROM (
    SELECT 43106 AS `triggerId`,92593 AS `questId`,465181 AS `objectiveId`
    UNION ALL SELECT 42910,96494,473490
) s
JOIN `quest_objectives` q ON q.`ID`=s.`objectiveId` AND q.`QuestID`=s.`questId` AND q.`Type`=19 AND q.`ObjectID`=s.`triggerId`
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger_template` t WHERE t.`Id`=s.`triggerId` AND t.`IsCustom`=0);

INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Shape`,`ShapeData0`,`ShapeData1`)
SELECT s.`spawnId`,1,s.`triggerId`,0,0,15,15
FROM (
    SELECT 9900102 AS `spawnId`,43106 AS `triggerId`
    UNION ALL SELECT 9900103,42910
) s
JOIN `areatrigger_template` t ON t.`Id`=s.`triggerId` AND t.`IsCustom`=0
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger_create_properties` p WHERE p.`Id`=s.`spawnId` AND p.`IsCustom`=1)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p ON p.`Id`=a.`AreaTriggerCreatePropertiesId` AND p.`IsCustom`=a.`IsCustom`
    WHERE p.`AreaTriggerId`=s.`triggerId` AND p.`IsAreatriggerCustom`=0
  );

INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`)
SELECT s.`spawnId`,s.`spawnId`,1,1,'0',s.`x`,s.`y`,s.`z`,0,0,0,0,'',s.`description`,0
FROM (
    SELECT 9900102 AS `spawnId`,43106 AS `triggerId`,5529.24 AS `x`,-2786.48 AS `y`,1548.36 AS `z`,'Quest 92593 - Dae''gun tower (inferred height and radius)' AS `description`
    UNION ALL SELECT 9900103,42910,5529.01,-3840.17,1611.33,'Quest 96494 - Hyjal Summit entrance (inferred radius)'
) s
JOIN `areatrigger_create_properties` p ON p.`Id`=s.`spawnId` AND p.`IsCustom`=1 AND p.`AreaTriggerId`=s.`triggerId` AND p.`IsAreatriggerCustom`=0
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger` a WHERE a.`SpawnId`=s.`spawnId`)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p2 ON p2.`Id`=a.`AreaTriggerCreatePropertiesId` AND p2.`IsCustom`=a.`IsCustom`
    WHERE p2.`AreaTriggerId`=s.`triggerId` AND p2.`IsAreatriggerCustom`=0
  );
