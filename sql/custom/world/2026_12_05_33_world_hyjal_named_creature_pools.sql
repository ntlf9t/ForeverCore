-- Quest 95379 has one named warlock, and 93422 describes a single courier
-- moving between camps. Pool the imported alternative positions; the exact
-- patrols are unknown, so these one-member pools are approximations.
START TRANSACTION;

INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990001,1,'Hyjal: Brashann Grimdark (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990001)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=260440 AND `map`=1 AND `guid` BETWEEN 47600208 AND 47600210)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 47600208 AND 47600210);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990001,0,'Hyjal: Brashann Grimdark'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990001 AND p.`max_limit`=1
  AND p.`description`='Hyjal: Brashann Grimdark (inferred single spawn)'
WHERE c.`id`=260440 AND c.`map`=1 AND c.`guid` BETWEEN 47600208 AND 47600210
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=260440 AND `map`=1 AND `guid` BETWEEN 47600208 AND 47600210)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 47600208 AND 47600210 AND m.`poolSpawnId`<>990001)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);

INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990002,1,'Hyjal: Blackthorne Courier (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990002)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=264508 AND `map`=1 AND `guid` BETWEEN 47620108 AND 47620109)=2
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 47620108 AND 47620109);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990002,0,'Hyjal: Blackthorne Courier'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990002 AND p.`max_limit`=1
  AND p.`description`='Hyjal: Blackthorne Courier (inferred single spawn)'
WHERE c.`id`=264508 AND c.`map`=1 AND c.`guid` BETWEEN 47620108 AND 47620109
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=264508 AND `map`=1 AND `guid` BETWEEN 47620108 AND 47620109)=2
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 47620108 AND 47620109 AND m.`poolSpawnId`<>990002)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);

COMMIT;
