-- Bait the Beast (93444): 1293329 requires focus 2294 and summons the meal object.
-- The focus position comes from a recorded objective gain; its 40-yard radius is inferred.
START TRANSACTION;

INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`VerifiedBuild`) VALUES
(990004,8,0,'North-western ridge (quest focus)',1,2294,40,0),
(651942,5,125159,'Nightsaber Meal',2,0,1,71037)
ON DUPLICATE KEY UPDATE `entry`=VALUES(`entry`);

INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`)
VALUES (651942,'zhCN','夜刃豹肉',0)
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 920048003,990004,1,0,0,'0',0,0,0,-1,5787.6,-3329.8,1635.3,0,0,0,0,1,300,255,1,'',NULL,0
FROM `gameobject_template` t
WHERE t.`entry`=990004 AND t.`type`=8 AND t.`Data0`=2294 AND t.`Data1`=40
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=990004)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048003);

COMMIT;
