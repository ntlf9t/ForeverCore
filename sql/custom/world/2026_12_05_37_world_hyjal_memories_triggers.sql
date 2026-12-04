-- The two exploration objectives must be completed before their landmark
-- quest enders can be used. The existing ender spawns provide the locations;
-- the 10-yard spherical trigger shape and radius are inferred.
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`)
SELECT s.`triggerId`,0,0,0,0,0
FROM (
    SELECT 40396 AS `triggerId`,92101 AS `questId`,466710 AS `objectiveId`,920013016 AS `guid`,652438 AS `objectId`
    UNION ALL SELECT 40407,93510,477683,920013019,654126
) s
JOIN `quest_objectives` q ON q.`ID`=s.`objectiveId` AND q.`QuestID`=s.`questId` AND q.`Type`=19 AND q.`ObjectID`=s.`triggerId`
JOIN `gameobject` g ON g.`guid`=s.`guid` AND g.`id`=s.`objectId`
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger_template` t WHERE t.`Id`=s.`triggerId` AND t.`IsCustom`=0);

INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Shape`,`ShapeData0`,`ShapeData1`)
SELECT s.`spawnId`,1,s.`triggerId`,0,0,10,10
FROM (
    SELECT 9900100 AS `spawnId`,40396 AS `triggerId`,920013016 AS `guid`,652438 AS `objectId`
    UNION ALL SELECT 9900101,40407,920013019,654126
) s
JOIN `gameobject` g ON g.`guid`=s.`guid` AND g.`id`=s.`objectId`
JOIN `areatrigger_template` t ON t.`Id`=s.`triggerId` AND t.`IsCustom`=0
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger_create_properties` p WHERE p.`Id`=s.`spawnId` AND p.`IsCustom`=1)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p ON p.`Id`=a.`AreaTriggerCreatePropertiesId` AND p.`IsCustom`=a.`IsCustom`
    WHERE p.`AreaTriggerId`=s.`triggerId` AND p.`IsAreatriggerCustom`=0
  );

INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`)
SELECT s.`spawnId`,s.`spawnId`,1,g.`map`,g.`spawnDifficulties`,g.`position_x`,g.`position_y`,g.`position_z`,0,g.`phaseUseFlags`,g.`PhaseId`,g.`PhaseGroup`,'',s.`description`,0
FROM (
    SELECT 9900100 AS `spawnId`,40396 AS `triggerId`,920013016 AS `guid`,652438 AS `objectId`,'Quest 92101 - Tobin carving (inferred radius)' AS `description`
    UNION ALL SELECT 9900101,40407,920013019,654126,'Quest 93510 - Tobin anchor (inferred radius)'
) s
JOIN `gameobject` g ON g.`guid`=s.`guid` AND g.`id`=s.`objectId`
JOIN `areatrigger_create_properties` p ON p.`Id`=s.`spawnId` AND p.`IsCustom`=1 AND p.`AreaTriggerId`=s.`triggerId` AND p.`IsAreatriggerCustom`=0
WHERE NOT EXISTS (SELECT 1 FROM `areatrigger` a WHERE a.`SpawnId`=s.`spawnId`)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p2 ON p2.`Id`=a.`AreaTriggerCreatePropertiesId` AND p2.`IsCustom`=a.`IsCustom`
    WHERE p2.`AreaTriggerId`=s.`triggerId` AND p2.`IsAreatriggerCustom`=0
  );
