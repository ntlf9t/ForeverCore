-- Quest 91883 describes one elusive patrolling Zarrat. The 15 imported
-- positions were all spawned at once; a one-member pool is an inferred
-- approximation that keeps the positions without spawning 15 copies.
-- Do not take over a pool or spawn already configured by another update.
START TRANSACTION;

INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990000,1,'Hyjal: Zarrat Wormwing (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990000)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=260826 AND `map`=1 AND `guid` BETWEEN 47610192 AND 47610206)=15
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 47610192 AND 47610206);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990000,0,'Hyjal: Zarrat Wormwing'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990000 AND p.`max_limit`=1
  AND p.`description`='Hyjal: Zarrat Wormwing (inferred single spawn)'
WHERE c.`id`=260826 AND c.`map`=1 AND c.`guid` BETWEEN 47610192 AND 47610206
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=260826 AND `map`=1 AND `guid` BETWEEN 47610192 AND 47610206)=15
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 47610192 AND 47610206 AND m.`poolSpawnId`<>990000)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);

COMMIT;
