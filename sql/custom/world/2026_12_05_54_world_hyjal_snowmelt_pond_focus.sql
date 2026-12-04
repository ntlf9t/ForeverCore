-- Water of Hyjal (93830): Water Sample requires focus 2273. The focus is
-- approximated over the client-map pond in the Deadwood area; its radius is inferred.
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`VerifiedBuild`)
VALUES (990005,8,0,'Mount Hyjal Snowmelt Pond (quest focus)',1,2273,40,0)
ON DUPLICATE KEY UPDATE `entry`=VALUES(`entry`);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`)
SELECT 920048005,990005,1,'0',4750,-1740,1142.7,0,0,0,0,1,300,255,1
FROM `gameobject_template` t
WHERE t.`entry`=990005 AND t.`type`=8 AND t.`Data0`=2273 AND t.`Data1`=40
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=990005)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048005);
