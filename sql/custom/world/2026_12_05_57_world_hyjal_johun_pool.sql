-- Johun is one named quest giver. His two nearby imported positions are
-- treated as alternatives; his original patrol or exact location is unknown.
INSERT INTO `pool_template` (`entry`,`max_limit`,`description`)
SELECT 990005,1,'Hyjal: Johun Dillas (inferred single spawn)'
WHERE NOT EXISTS (SELECT 1 FROM `pool_template` WHERE `entry`=990005)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=249234 AND `map`=1 AND `guid` IN (24923400,24923401))=2
  AND NOT EXISTS (SELECT 1 FROM `pool_members` WHERE `type`=0 AND `spawnId` IN (24923400,24923401));

INSERT INTO `pool_members` (`type`,`spawnId`,`poolSpawnId`,`chance`,`description`)
SELECT 0,c.`guid`,990005,0,'Hyjal: Johun Dillas'
FROM `creature` c
JOIN `pool_template` p ON p.`entry`=990005 AND p.`max_limit`=1 AND p.`description`='Hyjal: Johun Dillas (inferred single spawn)'
WHERE c.`id`=249234 AND c.`map`=1 AND c.`guid` IN (24923400,24923401)
  AND (SELECT COUNT(*) FROM `creature` WHERE `id`=249234 AND `map`=1 AND `guid` IN (24923400,24923401))=2
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId` IN (24923400,24923401) AND m.`poolSpawnId`<>990005)
  AND NOT EXISTS (SELECT 1 FROM `pool_members` m WHERE m.`type`=0 AND m.`spawnId`=c.`guid`);
