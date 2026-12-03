-- Hyjal residual quest-item sources and quest-addon completion.
-- Adds only live entity sources; crafted/provided/spell-converted items remain source-less in loot tables by design.
-- Safe to run again.

START TRANSACTION;

DELETE FROM `creature_template` WHERE `entry`=259874;
DELETE FROM `creature_template_difficulty` WHERE `Entry`=259874 AND `DifficultyID`=0;
DELETE FROM `creature_template_model` WHERE `CreatureID`=259874;
DELETE FROM `creature_classic_level` WHERE `entry`=259874;
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (259874,0,0,'Deadwood Warden',16,0,1,1.14286,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'',NULL,0);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES (259874,0,0,0,0,0,1.25,1,1,1,343063,134217728,0,0,259874,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (259874,0,1010,1.4,1,0);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (259874,56,57);
DELETE FROM `creature_template_locale` WHERE `entry`=259874 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES (259874,'zhCN','死木守卫',71139);
DELETE FROM `creature` WHERE `guid`=920046000;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (920046000,259874,1,0,0,'0',0,0,0,-1,0,0,4938.0,-1871.0,1146.37,0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0);

DELETE FROM `gameobject_template` WHERE `entry` IN (653120,656809,656812);
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (653120,656809,656812);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data20`,`VerifiedBuild`) VALUES (653120,3,125420,'Sturdy Tree Branch',6.0,43,141192,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (653120,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=653120 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (653120,'zhCN','坚固树枝',71139);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data20`,`VerifiedBuild`) VALUES (656809,3,126474,'Pile of Nails',2.0,43,141779,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (656809,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656809 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656809,'zhCN','铉子堆',71139);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data20`,`VerifiedBuild`) VALUES (656812,3,127006,'Bracket',0.15,43,141780,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (656812,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656812 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656812,'zhCN','支架',71139);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 920047000 AND 920047025;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(920047000,653120,1,0,0,'0',0,0,0,-1,4540.36,-1798.04,1244.07,0,0,0,0,1,120,255,1,'',NULL,0),
(920047001,656809,1,0,0,'0',0,0,0,-1,5435,-2430,1468,0,0,0,0,1,120,255,1,'',NULL,0),
(920047002,656809,1,0,0,'0',0,0,0,-1,5440,-2430,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047003,656809,1,0,0,'0',0,0,0,-1,5445,-2430,1470,0,0,0,0,1,120,255,1,'',NULL,0),
(920047004,656809,1,0,0,'0',0,0,0,-1,5450,-2430,1468,0,0,0,0,1,120,255,1,'',NULL,0),
(920047005,656809,1,0,0,'0',0,0,0,-1,5455,-2430,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047006,656809,1,0,0,'0',0,0,0,-1,5435,-2438,1470,0,0,0,0,1,120,255,1,'',NULL,0),
(920047007,656809,1,0,0,'0',0,0,0,-1,5440,-2438,1468,0,0,0,0,1,120,255,1,'',NULL,0),
(920047008,656809,1,0,0,'0',0,0,0,-1,5445,-2438,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047009,656809,1,0,0,'0',0,0,0,-1,5450,-2438,1470,0,0,0,0,1,120,255,1,'',NULL,0),
(920047010,656809,1,0,0,'0',0,0,0,-1,5455,-2438,1468,0,0,0,0,1,120,255,1,'',NULL,0),
(920047020,656812,1,0,0,'0',0,0,0,-1,5465,-2450,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047021,656812,1,0,0,'0',0,0,0,-1,5471,-2450,1470,0,0,0,0,1,120,255,1,'',NULL,0),
(920047022,656812,1,0,0,'0',0,0,0,-1,5477,-2450,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047023,656812,1,0,0,'0',0,0,0,-1,5465,-2458,1470,0,0,0,0,1,120,255,1,'',NULL,0),
(920047024,656812,1,0,0,'0',0,0,0,-1,5471,-2458,1469,0,0,0,0,1,120,255,1,'',NULL,0),
(920047025,656812,1,0,0,'0',0,0,0,-1,5477,-2458,1470,0,0,0,0,1,120,255,1,'',NULL,0);

UPDATE `creature_template_difficulty` SET `LootID`=249474 WHERE `Entry`=249474 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=259874 AND `ItemType`=0 AND `Item`=272936;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (259874,0,272936,41.18,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249474 AND `ItemType`=0 AND `Item`=274586;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249474,0,274586,100,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141192 AND `ItemType`=0 AND `Item`=274617;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141192,0,274617,100,1,1,0,1,1,'Forever Hyjal quest object');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141779 AND `ItemType`=0 AND `Item`=276087;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141779,0,276087,100,1,1,0,1,1,'Forever Hyjal quest object');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141780 AND `ItemType`=0 AND `Item`=276088;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141780,0,276088,100,1,1,0,1,1,'Forever Hyjal quest object');

-- Default addon rows for quests whose addon fields are intentionally all zero.
INSERT INTO `quest_template_addon` (`ID`) VALUES (91564) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (91696) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (92100) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (93444) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (93521) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (94479) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (95379) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (96998) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (97000) ON DUPLICATE KEY UPDATE `ID`=`ID`;
INSERT INTO `quest_template_addon` (`ID`) VALUES (97001) ON DUPLICATE KEY UPDATE `ID`=`ID`;

-- 96561 Last Wishes: the provided Embroidered Scabbard (274795) emits spell event 104098 when used.
-- No event script existed, so the fishing invitation/item (274800) could never be created.
DELETE FROM `event_scripts` WHERE `id`=104098;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`,`Comment`) VALUES
(104098,0,17,274800,1,0,0,0,0,0,'Last Wishes - Embroidered Scabbard creates fishing invitation 274800');

COMMIT;
