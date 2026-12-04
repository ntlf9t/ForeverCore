-- Memory Mist (96303): XY follows recorded objective gains (Efficient Games,
-- CC BY 4.0, https://efficient.games); height above the terrain is inferred.
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`)
SELECT s.`guid`,273458,1,'0',s.`x`,s.`y`,s.`z`,0,60,0,0
FROM (
    SELECT 920049028 AS `guid`,5430.3 AS `x`,-3422.8 AS `y`,1564.05 AS `z`
    UNION ALL SELECT 920049029,5434.1,-3413.9,1566.96
    UNION ALL SELECT 920049030,5490.2,-3403.5,1565.81
    UNION ALL SELECT 920049031,5508.6,-3420.3,1565.18
    UNION ALL SELECT 920049032,5513.9,-3461.2,1561.17
) s
JOIN `creature_template` t ON t.`entry`=273458
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid`=s.`guid`);
