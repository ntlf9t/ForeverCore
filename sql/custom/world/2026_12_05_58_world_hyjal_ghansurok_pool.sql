-- The three imported positions are alternatives for the named chimaera
-- in Bait the Beast. The original bait-driven encounter remains unknown.
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990006,1,'Hyjal: Ghansurok bait target (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990006)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=264867 AND `map`=1 AND `guid` BETWEEN 47600211 AND 47600213)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 47600211 AND 47600213);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990006,0,'Hyjal: Ghansurok bait target'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990006 AND p.`max_limit`=1 AND p.`description`='Hyjal: Ghansurok bait target (inferred single spawn)'
WHERE c.`id`=264867 AND c.`map`=1 AND c.`guid` BETWEEN 47600211 AND 47600213
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=264867 AND `map`=1 AND `guid` BETWEEN 47600211 AND 47600213)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 47600211 AND 47600213 AND m.`poolSpawnId`<>990006)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);
