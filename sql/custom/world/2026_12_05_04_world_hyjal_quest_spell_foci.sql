-- Arch Absolution (96302) and Sacred Refreshment (96979).
-- The client spells require focus IDs 2293 and 2301 and directly award the
-- objective credits. The live item-use snapshots give positions but not the
-- original focus objects, so these invisible server-side foci use those
-- approximate positions and a conservative inferred 10-yard radius.
START TRANSACTION;

INSERT IGNORE INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`VerifiedBuild`) VALUES
(990001,8,0,'Server Focus - Defiler''s Remains',1,2293,10,0),
(990002,8,0,'Server Focus - Tranquility Falls',1,2301,10,0);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 920048001,990001,1,0,0,'0',0,0,0,-1,5374,-3376.6,1587.63,0,0,0,0,1,300,255,1,'',NULL,0
FROM `gameobject_template` t
WHERE t.`entry`=990001 AND t.`type`=8 AND t.`Data0`=2293 AND t.`Data1`=10
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=990001 AND `map`=1)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048001);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`)
SELECT 920048002,990002,1,0,0,'0',0,0,0,-1,5266,-2360.2,1427.56,0,0,0,0,1,300,255,1,'',NULL,0
FROM `gameobject_template` t
WHERE t.`entry`=990002 AND t.`type`=8 AND t.`Data0`=2301 AND t.`Data1`=10
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=990002 AND `map`=1)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `guid`=920048002);

INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`)
SELECT 264795,96302,0
FROM `gameobject` g JOIN `gameobject_template` t ON t.`entry`=g.`id`
WHERE g.`guid`=920048001 AND g.`id`=990001 AND g.`map`=1
  AND t.`type`=8 AND t.`Data0`=2293 AND t.`Data1`=10;

INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`)
SELECT 267109,96979,0
FROM `gameobject` g JOIN `gameobject_template` t ON t.`entry`=g.`id`
WHERE g.`guid`=920048002 AND g.`id`=990002 AND g.`map`=1
  AND t.`type`=8 AND t.`Data0`=2301 AND t.`Data1`=10;

COMMIT;
