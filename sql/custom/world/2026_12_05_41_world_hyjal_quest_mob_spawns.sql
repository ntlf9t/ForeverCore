-- Historical Efficient Games loot observations place these quest enemies at
-- the listed XY positions (CC BY 4.0, https://efficient.games). They are
-- player observations, not exact spawn or patrol points. Z is terrain height
-- from the client maps. Respawn, wander and orientation follow existing spawns.
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`)
SELECT s.`guid`,s.`entry`,1,'0',s.`x`,s.`y`,s.`z`,0,300,5,1
FROM (
    SELECT 9900200 AS `guid`,249247 AS `entry`,4987.3 AS `x`,-1639.0 AS `y`,1350.53 AS `z`
    UNION ALL SELECT 9900201,249247,5106.5,-1816.7,1332.09
    UNION ALL SELECT 9900202,249247,5117.7,-1710.9,1332.01
    UNION ALL SELECT 9900203,249247,5142.6,-1730.5,1334.14
    UNION ALL SELECT 9900204,249247,5166.9,-1734.3,1336.13
    UNION ALL SELECT 9900205,249229,5540.3,-2527.3,1479.61
    UNION ALL SELECT 9900206,249229,5549.7,-2569.2,1480.41
    UNION ALL SELECT 9900207,249229,5567.2,-2648.7,1484.90
    UNION ALL SELECT 9900208,249229,5644.6,-2830.6,1514.15
    UNION ALL SELECT 9900209,249229,5662.6,-2994.8,1549.99
    UNION ALL SELECT 9900210,249229,5704.7,-3065.2,1565.55
) s
JOIN `creature_template` t ON t.`entry`=s.`entry`
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid`=s.`guid`)
  AND NOT EXISTS (
    SELECT 1 FROM `creature` c WHERE c.`id`=s.`entry` AND c.`map`=1
      AND POW(c.`position_x`-s.`x`,2)+POW(c.`position_y`-s.`y`,2)<400
  );
