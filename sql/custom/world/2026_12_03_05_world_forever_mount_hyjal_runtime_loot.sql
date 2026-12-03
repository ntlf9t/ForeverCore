-- Mount Hyjal: missing quest-loot sources, object pickups and item-spell credit triggers.
-- Sources: live WoW Forever snapshots 71037/71091 and verified Wowhead quest item/object points.
-- Safe to run again: entity rows and loot pairs are replaced by key.

START TRANSACTION;

DELETE FROM `creature_template` WHERE `entry` IN (251199,260148,249223);
DELETE FROM `creature_template_difficulty` WHERE `DifficultyID`=0 AND `Entry` IN (251199,260148,249223);
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (251199,260148,249223);
DELETE FROM `creature_classic_level` WHERE `entry` IN (251199,260148,249223);

-- 251199: 挠头者
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (251199,0,0,'Head Scratcher',NULL,NULL,NULL,NULL,0,0,16,0,1,1.14286,1,1,0,2000,2000,1,1,1,0,2048,0,4,0,1,0,'',0,1,0,0,0,0,1,0,0,'',NULL,0);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES (251199,0,0,0,0,0,3.5,1,1,1,332003,1,0,0,251199,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (251199,0,136876,1.1,1,0);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (251199,60,60);

-- 260148: 天灾复生者
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (260148,0,0,'Scourge Reanimator',NULL,NULL,NULL,NULL,0,0,16,0,1,1.14286,1,0,0,2000,2000,1,1,2,0,2048,0,0,0,6,0,'',0,1,0,0,0,0,1,0,0,'',NULL,0);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES (260148,0,0,0,0,0,1.2,1.3,1,1,343348,134217728,0,0,260148,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (260148,0,16197,1.25,1,0);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (260148,59,59);

-- 249223: 虫翼幼禽
INSERT INTO `creature_template` (`entry`,`KillCredit1`,`KillCredit2`,`name`,`femaleName`,`subname`,`TitleAlt`,`IconName`,`RequiredExpansion`,`VignetteID`,`faction`,`npcflag`,`speed_walk`,`speed_run`,`scale`,`Classification`,`dmgschool`,`BaseAttackTime`,`RangeAttackTime`,`BaseVariance`,`RangeVariance`,`unit_class`,`unit_flags`,`unit_flags2`,`unit_flags3`,`family`,`trainer_class`,`type`,`VehicleId`,`AIName`,`MovementType`,`ExperienceModifier`,`RacialLeader`,`movementId`,`WidgetSetID`,`WidgetSetUnitConditionID`,`RegenHealth`,`CreatureImmunitiesId`,`flags_extra`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (249223,0,0,'Wormwing Fledgling',NULL,NULL,NULL,NULL,0,0,16,0,1,1.14286,1,0,0,2000,2000,1,1,1,0,2048,0,0,0,7,0,'',0,1,0,0,0,0,1,0,0,'',NULL,0);
INSERT INTO `creature_template_difficulty` (`Entry`,`DifficultyID`,`LevelScalingDeltaMin`,`LevelScalingDeltaMax`,`ContentTuningID`,`HealthScalingExpansion`,`HealthModifier`,`ManaModifier`,`ArmorModifier`,`DamageModifier`,`CreatureDifficultyID`,`TypeFlags`,`TypeFlags2`,`TypeFlags3`,`LootID`,`PickPocketLootID`,`SkinLootID`,`GoldMin`,`GoldMax`,`StaticFlags1`,`StaticFlags2`,`StaticFlags3`,`StaticFlags4`,`StaticFlags5`,`StaticFlags6`,`StaticFlags7`,`StaticFlags8`,`VerifiedBuild`) VALUES (249223,0,0,0,0,0,0.8,1,1,1,328793,134217728,0,0,249223,0,0,0,0,0,0,0,0,0,0,0,0,0);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES (249223,0,3022,1,1,0);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (249223,56,56);

DELETE FROM `creature` WHERE `guid` BETWEEN 920043000 AND 920043004;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(920043000,251199,1,0,0,'0',0,0,0,-1,0,0,4711.1,-2174.4,1199.27,0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(920043001,260148,1,0,0,'0',0,0,0,-1,0,0,5021.3,-1862.0,1328.03,0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(920043002,249223,1,0,0,'0',0,0,0,-1,0,0,4893.4,-2745.2,1431.94,0,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(920043003,249223,1,0,0,'0',0,0,0,-1,0,0,4904.8,-2809.2,1435.22,1,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0),
(920043004,249223,1,0,0,'0',0,0,0,-1,0,0,4969.9,-2840.7,1441.0,2,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,0);

DELETE FROM `gameobject_template` WHERE `entry` IN (577746,650902,656518);
DELETE FROM `gameobject_template_addon` WHERE `entry` IN (577746,650902,656518);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data20`,`VerifiedBuild`) VALUES (577746,3,90543,'Hyjal Owl Nest','','','',0.75,4088,144881,60,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (577746,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=577746 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (577746,'zhCN','海加尔猫头鹰巢',71139);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data20`,`VerifiedBuild`) VALUES (650902,3,124842,'Tarnished Highfeather Bangle','','','',0.6,4088,140813,0,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (650902,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=650902 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (650902,'zhCN','黯淡的高羽手镯',71139);
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`IconName`,`castBarCaption`,`unk1`,`size`,`Data0`,`Data1`,`Data2`,`Data20`,`VerifiedBuild`) VALUES (656518,3,125135,'Sun-Bleached Bonepile','','','',0.8,4088,141719,0,4097,71139);
INSERT INTO `gameobject_template_addon` (`entry`,`faction`,`flags`) VALUES (656518,0,0);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656518 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656518,'zhCN','日晒漂白的骨堆',71139);
DELETE FROM `gameobject` WHERE `guid` BETWEEN 920044000 AND 920044023;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
(920044000,577746,1,0,0,'0',0,0,0,-1,4673.2,-2077.5,1224.25,0,0,0,0,1,120,255,1,'',NULL,0),
(920044001,650902,1,0,0,'0',0,0,0,-1,4902.5,-2751.6,1431.94,0,0,0,0,1,120,255,1,'',NULL,0),
(920044002,650902,1,0,0,'0',0,0,0,-1,4903.2,-2767.7,1436.17,0,0,0,0,1,120,255,1,'',NULL,0),
(920044003,650902,1,0,0,'0',0,0,0,-1,4916.2,-2739.5,1430.8,0,0,0,0,1,120,255,1,'',NULL,0),
(920044004,650902,1,0,0,'0',0,0,0,-1,4924.5,-2494.4,1434.57,0,0,0,0,1,120,255,1,'',NULL,0),
(920044005,650902,1,0,0,'0',0,0,0,-1,4927.1,-2485.3,1440.28,0,0,0,0,1,120,255,1,'',NULL,0),
(920044006,650902,1,0,0,'0',0,0,0,-1,4928.4,-2580,1428.52,0,0,0,0,1,120,255,1,'',NULL,0),
(920044007,650902,1,0,0,'0',0,0,0,-1,4985,-2606.6,1423.44,0,0,0,0,1,120,255,1,'',NULL,0),
(920044008,650902,1,0,0,'0',0,0,0,-1,5023.3,-2480.4,1434.82,0,0,0,0,1,120,255,1,'',NULL,0),
(920044009,656518,1,0,0,'0',0,0,0,-1,4992,-1785.5,1320.33,0,0,0,0,1,120,255,1,'',NULL,0),
(920044010,656518,1,0,0,'0',0,0,0,-1,4996.2,-1768.4,1339.22,0,0,0,0,1,120,255,1,'',NULL,0),
(920044011,656518,1,0,0,'0',0,0,0,-1,5004.8,-1870.6,1326.3,0,0,0,0,1,120,255,1,'',NULL,0),
(920044012,656518,1,0,0,'0',0,0,0,-1,5008,-1833,1324.05,0,0,0,0,1,120,255,1,'',NULL,0),
(920044013,656518,1,0,0,'0',0,0,0,-1,5068.1,-1817.8,1332.65,0,0,0,0,1,120,255,1,'',NULL,0),
(920044014,656518,1,0,0,'0',0,0,0,-1,5120.6,-1817.9,1333.73,0,0,0,0,1,120,255,1,'',NULL,0),
(920044015,656518,1,0,0,'0',0,0,0,-1,5126.9,-1734.1,1335.17,0,0,0,0,1,120,255,1,'',NULL,0),
(920044016,656518,1,0,0,'0',0,0,0,-1,5140.2,-1792.2,1337.67,0,0,0,0,1,120,255,1,'',NULL,0),
(920044017,656518,1,0,0,'0',0,0,0,-1,5144.6,-1710.2,1336.39,0,0,0,0,1,120,255,1,'',NULL,0),
(920044018,656518,1,0,0,'0',0,0,0,-1,5148.9,-1781,1337.67,0,0,0,0,1,120,255,1,'',NULL,0),
(920044019,656518,1,0,0,'0',0,0,0,-1,5155,-1754.7,1336.49,0,0,0,0,1,120,255,1,'',NULL,0),
(920044020,656518,1,0,0,'0',0,0,0,-1,5166.9,-1734.3,1336.49,0,0,0,0,1,120,255,1,'',NULL,0),
(920044021,656518,1,0,0,'0',0,0,0,-1,5172,-1781.3,1336.49,0,0,0,0,1,120,255,1,'',NULL,0),
(920044022,656518,1,0,0,'0',0,0,0,-1,5180,-1717.9,1338.41,0,0,0,0,1,120,255,1,'',NULL,0),
(920044023,656518,1,0,0,'0',0,0,0,-1,5187.5,-1709.1,1341.28,0,0,0,0,1,120,255,1,'',NULL,0);

-- Missing quest-only creature loot.
UPDATE `creature_template_difficulty` SET `LootID`=249493 WHERE `Entry`=249493 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=249053 AND `ItemType`=0 AND `Item`=253341;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249053,0,253341,41.18,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=251199 AND `ItemType`=0 AND `Item`=251781;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (251199,0,251781,100,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=260148 AND `ItemType`=0 AND `Item`=268573;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (260148,0,268573,100,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249220 AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249220,0,268997,33.33,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249221 AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249221,0,268997,100,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249222 AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249222,0,268997,66.67,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249223 AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249223,0,268997,100,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=260826 AND `ItemType`=0 AND `Item`=268997;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (260826,0,268997,50,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249230 AND `ItemType`=0 AND `Item`=276100;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249230,0,276100,45.24,1,1,0,1,1,'Forever Hyjal quest source');
DELETE FROM `creature_loot_template` WHERE `Entry`=249493 AND `ItemType`=0 AND `Item`=274151;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (249493,0,274151,100,1,1,0,1,1,'Forever Hyjal quest source');

-- Missing quest-only gameobject loot.
DELETE FROM `gameobject_loot_template` WHERE `Entry`=144881 AND `ItemType`=0 AND `Item`=253341;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (144881,0,253341,100,1,1,0,1,1,'Forever Hyjal quest object');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=140813 AND `ItemType`=0 AND `Item`=273164;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (140813,0,273164,100,1,1,0,1,1,'Forever Hyjal quest object');
DELETE FROM `gameobject_loot_template` WHERE `Entry`=141719 AND `ItemType`=0 AND `Item`=275927;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES (141719,0,275927,100,1,1,0,1,1,'Forever Hyjal quest object');

-- DNT credit triggers at the observed item-use points.
DELETE FROM `creature` WHERE `guid` BETWEEN 920045000 AND 920045002;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=262049 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=262049 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES (262049,0,0,8,0,100,0,1287327,33,262049,7,'Hyjal quest item-use credit');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=1287327;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES (13,1,1287327,0,0,31,0,3,262049,0,'Hyjal quest item targets its credit trigger');
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (920045000,262049,1,0,0,'0',0,0,0,-1,0,0,4354.3,-3237.4,1046.39,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=264528 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=264528 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES (264528,0,0,8,0,100,0,1292532,33,264528,7,'Hyjal quest item-use credit');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=1292532;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES (13,1,1292532,0,0,31,0,3,264528,0,'Hyjal quest item targets its credit trigger');
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (920045001,264528,1,0,0,'0',0,0,0,-1,0,0,5374,-3376.6,1587.63,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=267213 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=267213 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES (267213,0,0,8,0,100,0,1298445,33,267213,7,'Hyjal quest item-use credit');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1 AND `SourceEntry`=1298445;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES (13,1,1298445,0,0,31,0,3,267213,0,'Hyjal quest item targets its credit trigger');
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES (920045002,267213,1,0,0,'0',0,0,0,-1,0,0,5266,-2360.2,1427.56,0,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,0);

-- Memory Mist: the existing 273458 wisps are the spell targets; they award credit 264715.
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=273458 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=273458 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES (273458,0,0,8,0,100,0,1292804,33,264715,7,'Memory Mist wisp - release credit');
-- Runtime loot-source Chinese names.
DELETE FROM `creature_template_locale` WHERE `entry`=251199 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES (251199,'zhCN','挠头者',71139);
DELETE FROM `creature_template_locale` WHERE `entry`=260148 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES (260148,'zhCN','天灾复生者',71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249223 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES (249223,'zhCN','虫翼幼禽',71139);
COMMIT;
