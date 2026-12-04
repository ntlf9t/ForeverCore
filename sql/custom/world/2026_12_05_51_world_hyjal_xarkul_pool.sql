-- Doomguard Xarkul is a named quest target. Treat the observed candidate
-- positions as a single active spawn; the original patrol is unknown.
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990004,1,'Hyjal: Doomguard Xarkul (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990004)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=267439 AND `map`=1 AND `guid` BETWEEN 47600216 AND 47600218)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 47600216 AND 47600218);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990004,0,'Hyjal: Doomguard Xarkul'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990004 AND p.`max_limit`=1 AND p.`description`='Hyjal: Doomguard Xarkul (inferred single spawn)'
WHERE c.`id`=267439 AND c.`map`=1 AND c.`guid` BETWEEN 47600216 AND 47600218
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=267439 AND `map`=1 AND `guid` BETWEEN 47600216 AND 47600218)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 47600216 AND 47600218 AND m.`poolSpawnId`<>990004)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);
