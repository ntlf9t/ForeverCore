-- Krol'dok's cave already has working teleport actions. Mark both trigger
-- volumes with the same non-interactive portal used at classic dungeon doors.
INSERT INTO `gameobject`
    (`guid`,`id`,`map`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,
     `position_x`,`position_y`,`position_z`,`orientation`,`rotation2`,`rotation3`,
     `spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`)
SELECT 922110002 + (a.`SpawnId` - 32),1100001,a.`MapId`,a.`SpawnDifficulties`,a.`PhaseUseFlags`,a.`PhaseId`,a.`PhaseGroup`,
       a.`PosX`,a.`PosY`,a.`PosZ`-1.5,a.`Orientation`,SIN(a.`Orientation`/2),COS(a.`Orientation`/2),
       120,255,1,0
FROM `areatrigger` a
WHERE a.`IsCustom`=1 AND (a.`SpawnId`,a.`AreaTriggerCreatePropertiesId`,a.`MapId`) IN ((32,322,0),(33,323,3039))
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g
                  WHERE g.`map`=a.`MapId` AND g.`id`=1100001
                    AND ABS(g.`position_x`-a.`PosX`)<1 AND ABS(g.`position_y`-a.`PosY`)<1
                    AND ABS(g.`position_z`-(a.`PosZ`-1.5))<1);
