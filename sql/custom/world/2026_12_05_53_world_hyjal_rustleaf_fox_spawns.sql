-- Fox Hole (92014) describes a fox burrow near Johun's camp. The existing
-- fox is far from the camp; these approximate positions and wandering are
-- inferred from the quest text, with Z sampled from the client terrain.
INSERT INTO `creature` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,`MovementType`)
SELECT s.`guid`,249474,1,'0',s.`x`,s.`y`,s.`z`,0,300,5,1
FROM (
    SELECT 920049022 AS `guid`,5422.0 AS `x`,-2408.0 AS `y`,1473.05 AS `z`
    UNION ALL SELECT 920049023,5412.0,-2434.0,1471.40
    UNION ALL SELECT 920049024,5410.0,-2464.0,1486.65
    UNION ALL SELECT 920049025,5479.0,-2456.0,1488.14
    UNION ALL SELECT 920049026,5492.0,-2425.0,1463.35
    UNION ALL SELECT 920049027,5474.0,-2395.0,1460.62
) s
JOIN `creature_template` t ON t.`entry`=249474
WHERE NOT EXISTS (SELECT 1 FROM `creature` c WHERE c.`guid`=s.`guid`)
  AND NOT EXISTS (
    SELECT 1 FROM `creature` c WHERE c.`id`=249474 AND c.`map`=1
      AND POW(c.`position_x`-s.`x`,2)+POW(c.`position_y`-s.`y`,2)<400
  );
