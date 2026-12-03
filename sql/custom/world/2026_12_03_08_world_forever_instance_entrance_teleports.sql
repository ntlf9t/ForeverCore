-- Register the custom Forever dungeon entrances with the legacy entrance index used by Dungeon Finder and Playerbots.
-- The trigger actions and their world positions already exist; this only lets the core expose their destinations through
-- ObjectMgr::LoadAreaTriggerTeleports after it starts accepting IsCustom = 1 area triggers.

DELETE FROM `areatrigger_teleport` WHERE `ID` IN (300,302,304,320,322,324,326,328);
INSERT INTO `areatrigger_teleport` (`ID`,`PortLocID`,`Name`) VALUES
(300,1104100,'Ruins of Lordaeron - Entrance'),
(302,1104102,'The Hall of Thanes - Entrance'),
(304,1104104,'Excavation Site: Wetlands - Entrance'),
(320,1104120,'The Drowned City - Entrance'),
(322,1104122,'Krol''dok Stronghold - Entrance'),
(324,1104124,'Alcaz Prison - Entrance'),
(326,1104126,'Blackmaw Hold - Entrance'),
(328,1104128,'The Shaper''s Terrace - Entrance');

-- City of Dalaran's physical way in is the Sewer Grate. Add an invisible custom sphere there as the legacy entrance index
-- and keep the existing grate script/gameobject as the authoritative interaction.
DELETE FROM `areatrigger_template` WHERE `IsCustom` = 1 AND `Id` = 330;
INSERT INTO `areatrigger_template` (`Id`,`IsCustom`,`Flags`,`ActionSetId`,`ActionSetFlags`,`VerifiedBuild`) VALUES
(330,1,0,0,0,0);
DELETE FROM `areatrigger_template_actions` WHERE `IsCustom` = 1 AND `AreaTriggerId` = 330;
INSERT INTO `areatrigger_template_actions` (`AreaTriggerId`,`IsCustom`,`ActionType`,`ActionParam`,`TargetType`) VALUES
(330,1,2,1104130,5);
DELETE FROM `areatrigger_create_properties` WHERE `IsCustom` = 1 AND `Id` = 330;
INSERT INTO `areatrigger_create_properties`
(`Id`,`IsCustom`,`AreaTriggerId`,`IsAreatriggerCustom`,`Flags`,`MoveCurveId`,`ScaleCurveId`,`MorphCurveId`,`FacingCurveId`,
 `AnimId`,`AnimKitId`,`DecalPropertiesId`,`SpellForVisuals`,`PositionalSoundKitId`,`TimeToTargetScale`,`Speed`,`SpeedIsTime`,
 `Shape`,`ShapeData0`,`ShapeData1`,`ShapeData2`,`ShapeData3`,`ShapeData4`,`ShapeData5`,`ShapeData6`,`ShapeData7`,`Roll`,`Pitch`,
 `Yaw`,`TargetRoll`,`TargetPitch`,`TargetYaw`,`ScriptName`,`VerifiedBuild`) VALUES
(330,1,330,1,0,0,0,0,0,-1,0,0,NULL,0,0,0,0,0,3,3,0,0,0,0,0,0,0,0,0,NULL,NULL,NULL,'',0);
DELETE FROM `areatrigger` WHERE `SpawnId` = 40;
INSERT INTO `areatrigger`
(`SpawnId`,`AreaTriggerCreatePropertiesId`,`IsCustom`,`MapId`,`SpawnDifficulties`,`PosX`,`PosY`,`PosZ`,`Orientation`,
 `PhaseUseFlags`,`PhaseId`,`PhaseGroup`,`ScriptName`,`Comment`,`VerifiedBuild`) VALUES
(40,330,1,0,'0',388.845,537.441,45.8465,0,1,0,0,'','City of Dalaran - dungeon entrance (Sewer Grate)',0);
DELETE FROM `areatrigger_teleport` WHERE `ID` = 330;
INSERT INTO `areatrigger_teleport` (`ID`,`PortLocID`,`Name`) VALUES
(330,1104130,'City of Dalaran - Entrance');

-- Restore AI bindings that later live-layout imports left empty. Aliased encounter names remain unchanged on purpose:
-- Mana Elemental -> Arcanic Enigma, Overseer Mugg -> Overlord Mugg, Deathless Guardians -> Deathless Marrow,
-- Infurnus -> Magmatus, and Ravasaur Hunters -> Tor'Rel/Izha'Rel.
UPDATE `creature_template`
SET `AIName` = 'SmartAI', `ScriptName` = ''
WHERE `entry` = 255699; -- Lordaeron Captain

UPDATE `creature_template` SET `AIName` = 'SmartAI', `ScriptName` = '' WHERE `entry` = 261316; -- Magmatus (Infurnus encounter)
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_cod_lyn' WHERE `entry` = 247032;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_cod_arcanic_enigma' WHERE `entry` = 246016;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_alcaz_cazass' WHERE `entry` = 255997;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_kds_mugg' WHERE `entry` = 258968;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_tdc_deathless_marrow' WHERE `entry` = 260202;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_shapers_torrel' WHERE `entry` = 261811;
UPDATE `creature_template` SET `AIName` = '', `ScriptName` = 'classic_boss_shapers_izharel' WHERE `entry` = 253218;
