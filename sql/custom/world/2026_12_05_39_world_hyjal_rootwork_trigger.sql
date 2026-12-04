-- QuestieDB's Forever trace records 74.13,36.27 and the historical objective
-- observation is at 5462.4,-3498.9. The original trigger's vertical extent is
-- unknown. The cylinder below the Well's surface is an approximation that
-- requires the player to descend; its radius and depth must be checked in game.
-- https://github.com/Questie/QuestieDB/blob/master/src/corrections/Forever/traces/foreverQuestTraces.lua
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`)
SELECT 42746,0,0,0,0,0 FROM DUAL
WHERE EXISTS (SELECT 1 FROM `quest_objectives` WHERE `ID`=463944 AND `QuestID`=92016 AND `Type`=19 AND `ObjectID`=42746)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_template` WHERE `Id`=42746 AND `IsCustom`=0);

INSERT INTO `areatrigger_create_properties` (`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`)
SELECT 9900104,1,42746,0,4,20,20,250,250,0,0 FROM DUAL
WHERE EXISTS (SELECT 1 FROM `areatrigger_template` WHERE `Id`=42746 AND `IsCustom`=0)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger_create_properties` WHERE `Id`=9900104 AND `IsCustom`=1)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p ON p.`Id`=a.`AreaTriggerCreatePropertiesId` AND p.`IsCustom`=a.`IsCustom`
    WHERE p.`AreaTriggerId`=42746 AND p.`IsAreatriggerCustom`=0
  );

INSERT INTO `areatrigger` (`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,`PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`)
SELECT 9900104,9900104,1,1,'0',5462.4,-3498.9,1150,0,0,0,0,'','Quest 92016 - deep roots (inferred radius and depth)',0 FROM DUAL
WHERE EXISTS (SELECT 1 FROM `areatrigger_create_properties` WHERE `Id`=9900104 AND `IsCustom`=1 AND `AreaTriggerId`=42746 AND `IsAreatriggerCustom`=0)
  AND NOT EXISTS (SELECT 1 FROM `areatrigger` WHERE `SpawnId`=9900104)
  AND NOT EXISTS (
    SELECT 1 FROM `areatrigger` a
    JOIN `areatrigger_create_properties` p ON p.`Id`=a.`AreaTriggerCreatePropertiesId` AND p.`IsCustom`=a.`IsCustom`
    WHERE p.`AreaTriggerId`=42746 AND p.`IsAreatriggerCustom`=0
  );
