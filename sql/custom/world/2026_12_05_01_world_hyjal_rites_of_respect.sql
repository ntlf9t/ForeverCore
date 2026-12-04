-- Rites of Respect (95611): the supplied item casts 1287327, which requires
-- spell focus 2287 and directly grants credit 262049. Template data is from
-- the WoW Forever 71139 object snapshot; the shrine position is approximate,
-- based on the observed item-use position and the existing terrain height.
START TRANSACTION;

INSERT IGNORE INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data14`,`Data15`,`Data16`,`VerifiedBuild`) VALUES
(642518,8,123676,'Druidic Shrine',0.5,2287,10,1,1,1,71139),
(651842,5,125135,'Stag Remains',0.75,0,0,0,0,0,71139);

INSERT IGNORE INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`)
VALUES (642518,'zhCN','德鲁伊祭坛',0),(651842,'zhCN','雄鹿遗骸',0);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 920048000,642518,1,0,0,'0',0,0,0,-1,4354.3,-3237.4,1046.39,0,0,0,0,1,300,255,1,'',NULL,0
FROM `gameobject_template` t
WHERE t.`entry`=642518 AND t.`type`=8 AND t.`Data0`=2287 AND t.`Data1`=10
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=642518 AND `map`=1)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048000);

INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`)
SELECT 256222,95611,0
FROM `gameobject` g
JOIN `gameobject_template` t ON t.`entry`=g.`id`
WHERE g.`guid`=920048000 AND g.`id`=642518 AND g.`map`=1
  AND t.`type`=8 AND t.`Data0`=2287 AND t.`Data1`=10;

COMMIT;
