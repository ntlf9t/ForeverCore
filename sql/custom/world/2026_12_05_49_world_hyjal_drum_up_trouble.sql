-- Drum Up Trouble: the observed Empty Drum fires event 100041.
-- Its position and immediate objective credit approximate the original chimaera encounter.
START TRANSACTION;

INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`Data2`,`Data3`,`Data4`,`Data6`,`Data10`,`Data22`,`Data23`,`Data26`,`Data32`,`VerifiedBuild`)
VALUES (573818,10,113170,'Empty Drum',0.6,0,0,100041,300,1,40,1253916,145000,1,1,1,71037)
ON DUPLICATE KEY UPDATE `entry`=VALUES(`entry`);

INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`)
VALUES (573818,'zhCN','空鼓',0)
ON DUPLICATE KEY UPDATE `name`=VALUES(`name`);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 920048004,573818,1,0,0,'0',0,0,0,-1,4875.5,-3031.6,1189.62,0,0,0,0,1,300,255,1,'',NULL,0
FROM `gameobject_template` t
WHERE t.`entry`=573818 AND t.`type`=10 AND t.`Data2`=100041
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=573818)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048004);

DELETE FROM `event_script_names` WHERE `Id`=100041 AND `ScriptName`='classic_event_forever_drum_up_trouble';
INSERT INTO `event_script_names` (`Id`,`ScriptName`) VALUES (100041,'classic_event_forever_drum_up_trouble');

COMMIT;
