-- MapDifficulty 6013/6338 (71139): the same dungeon layout in modes 1 and 201.
UPDATE `creature` SET `spawnDifficulties`='1,201' WHERE `map`=2999 AND `spawnDifficulties`='1';
UPDATE `gameobject` SET `spawnDifficulties`='1,201' WHERE `map`=2999 AND `spawnDifficulties`='1';
UPDATE `areatrigger` SET `SpawnDifficulties`='1,201' WHERE `MapId`=2999 AND `SpawnId` IN (6,9201) AND `SpawnDifficulties`='1';

-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0.
-- 70790: four level-14 Spiteful Phantoms in combat, one recorded XY. Place one,
-- not four copies; Z is the walkable floor connected to the adjacent citizens.
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`spawntimesecs`,`curHealthPct`)
SELECT 21300901,250652,2999,16611,'1,201',1504.17,75.46,61.642,86400,100
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `map`=2999 AND `id`=250652);
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`) VALUES (250652,14,14)
ON DUPLICATE KEY UPDATE `level_min`=VALUES(`level_min`),`level_max`=VALUES(`level_max`);

-- Restore the Captain-specific fields lost in the later generic template import.
-- Keep its newer display, scaling and flags. The existing loot includes 6641/6642.
UPDATE `creature_template` SET `faction`=3594 WHERE `entry`=255699 AND `faction`=16;
UPDATE `creature_template_difficulty` SET `LootID`=255699 WHERE `Entry`=255699 AND `DifficultyID`=0 AND `LootID`=0;
-- Retain the original rare's estimated level and coin range (reported 1s 98c).
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`)
SELECT 255699,20,20 WHERE NOT EXISTS (SELECT 1 FROM `creature_classic_level` WHERE `entry`=255699);
UPDATE `creature_template_difficulty` SET `GoldMin`=150,`GoldMax`=250
WHERE `Entry`=255699 AND `DifficultyID`=0 AND `GoldMin`=0 AND `GoldMax`=0;

-- EG combat casts: 70790 Web (5), Cleave (2); 70862 Mind Blast (4).
-- First/repeat windows are estimates, not measured cooldowns.
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES
(250488,0,1,0,4000,8000,15000,20000,11,745,2,'Tarantula - In combat - Web on victim'),
(250656,0,3,0,5000,8000,10000,15000,11,15496,2,'Fallen Berserker - In combat - Cleave on victim'),
(250660,0,4,0,6000,10000,12000,18000,11,1326990,2,'The Baron - In combat - Mind Blast on victim')
ON DUPLICATE KEY UPDATE `event_type`=VALUES(`event_type`),`event_param1`=VALUES(`event_param1`),`event_param2`=VALUES(`event_param2`),`event_param3`=VALUES(`event_param3`),`event_param4`=VALUES(`event_param4`),`action_type`=VALUES(`action_type`),`action_param1`=VALUES(`action_param1`),`target_type`=VALUES(`target_type`),`comment`=VALUES(`comment`);

-- A reloaded grid resets SmartAI phases, but not the saved encounter state.
-- Gate only event 1 (start), not the wipe/reset or individual wave actions.
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`Comment`) VALUES
(22,2,-21300268,0,13,1,3,3,2,1,'Ruins statue - do not restart after The Abandoned is defeated'),
(22,2,616225,1,13,1,5,3,2,1,'Warm Kindling - do not restart after Viktor is defeated')
ON DUPLICATE KEY UPDATE `NegativeCondition`=VALUES(`NegativeCondition`);

INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) VALUES
(250483,'zhCN','枯牙'),(250619,'zhCN','育雏寡妇蛛'),(250621,'zhCN','死尸'),(250630,'zhCN','瘟疫食尸鬼'),
(250651,'zhCN','复仇的市民'),(250652,'zhCN','怨毒幻影'),(250656,'zhCN','堕落的狂战士'),(250735,'zhCN','剧毒潜伏者'),
(250842,'zhCN','爱德华·织心'),(255964,'zhCN','堕落的通灵师'),(256040,'zhCN','深渊寡妇蛛'),(256097,'zhCN','比约克'),(265701,'zhCN','图曼上尉')
ON DUPLICATE KEY UPDATE `Name`=IF(COALESCE(`Name`,'')='',VALUES(`Name`),`Name`);
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`) VALUES
(571439,'zhCN','营火'),(571445,'zhCN','熔炉'),(571451,'zhCN','铁砧'),(572922,'zhCN','揉皱的纸条'),(614679,'zhCN','洛丹伦纹章'),
(616045,'zhCN','邮筒'),(616225,'zhCN','尚有余温的引火柴'),(616375,'zhCN','墓地仪式'),(701712,'zhCN','铁砧'),(701713,'zhCN','铁砧')
ON DUPLICATE KEY UPDATE `name`=IF(COALESCE(`name`,'')='',VALUES(`name`),`name`);
INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`) VALUES
(250656,0,0,'zhCN','%s被激怒了！'),(250657,0,0,'zhCN','迷途的灵魂啊……真是可悲。'),(250657,1,0,'zhCN','纵使身死……我也不会消逝。'),
(250660,0,0,'zhCN','砧板上又有鲜肉了！'),(250660,1,0,'zhCN','洛丹伦……原谅我……')
ON DUPLICATE KEY UPDATE `Text`=IF(COALESCE(`Text`,'')='',VALUES(`Text`),`Text`);

INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`) VALUES
(95189,'zhCN','洛丹伦纹章','将洛丹伦纹章交给暴风城的德娜·肯尼迪女士。','纹章虽已磨损，洛丹伦的印记仍清晰可辨。王国覆灭后，能保存下来的遗物已不多了。暴风城里一定有人认得它。'),
(95204,'zhCN','洛丹伦纹章','将洛丹伦纹章交给幽暗城的奥兰·斯内克威瑟。','这枚饱经风霜的纹章上还留着洛丹伦的印记。带它去幽暗城吧，对那些曾经生活在这里的人来说，它绝不只是一块旧金属。'),
(95195,'zhCN','血污徽章','收集10枚血污徽章，交给暴风城的马库斯·乔纳森将军。','这枚旧联盟徽章曾属于一名洛丹伦士兵。在废墟里多找找吧，也许还有别的徽章能送回阵亡将士的家人手中。'),
(97288,'zhCN','无尽的折磨','将憎恶头颅交给幽暗城的大药剂师法拉尼尔。','怪物倒下时，脑袋也跟着滚了下来。脖子上的旧缝线说明它已被接回去好几次，一次比一次不牢靠。幽暗城的大药剂师或许知道其中的缘由。')
ON DUPLICATE KEY UPDATE `LogTitle`=IF(COALESCE(`LogTitle`,'')='',VALUES(`LogTitle`),`LogTitle`),`LogDescription`=IF(COALESCE(`LogDescription`,'')='',VALUES(`LogDescription`),`LogDescription`),`QuestDescription`=IF(COALESCE(`QuestDescription`,'')='',VALUES(`QuestDescription`),`QuestDescription`);
