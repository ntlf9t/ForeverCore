-- Quest 93615 names Brie as one kitten. Treat the three imported positions as
-- alternatives, not three simultaneous copies; the original patrol is unknown.
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990003,1,'Hyjal: Brie (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990003)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=255773 AND `map`=1 AND `guid` BETWEEN 25577300 AND 25577302)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` BETWEEN 25577300 AND 25577302);

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990003,0,'Hyjal: Brie'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990003 AND p.`max_limit`=1 AND p.`description`='Hyjal: Brie (inferred single spawn)'
WHERE c.`id`=255773 AND c.`map`=1 AND c.`guid` BETWEEN 25577300 AND 25577302
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=255773 AND `map`=1 AND `guid` BETWEEN 25577300 AND 25577302)=3
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` BETWEEN 25577300 AND 25577302 AND m.`poolSpawnId`<>990003)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);
