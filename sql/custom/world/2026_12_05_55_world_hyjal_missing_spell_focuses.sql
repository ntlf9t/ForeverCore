-- Client item spells require these focuses. Positions use existing quest
-- landmarks or recorded objective locations; radii and some heights are inferred.
INSERT INTO `gameobject_template` (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data1`,`VerifiedBuild`) VALUES
(990006,8,0,'Ruined War Machinery (quest focus)',1,2305,40,0),
(990007,8,0,'Well of Eternity (quest focus)',1,2296,100,0),
(990008,8,0,'Deadwood Shallows (quest focus)',1,2297,40,0),
(990009,8,0,'Veteran''s Legacy (quest focus)',1,2298,50,0),
(990010,8,0,'Mourning''s Rest lich bone pile (quest focus)',1,2304,30,0),
(990011,8,0,'Top of Horde Mage Tower (quest focus)',1,2302,25,0)
ON DUPLICATE KEY UPDATE `entry`=VALUES(`entry`);

INSERT INTO `gameobject` (`guid`,`id`,`map`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`)
SELECT s.`guid`,s.`entry`,1,'0',s.`x`,s.`y`,s.`z`,0,0,0,0,1,300,255,1
FROM (
    SELECT 920048006 AS `guid`,990006 AS `entry`,4512.0 AS `x`,-3535.0 AS `y`,989.0 AS `z`,2305 AS `focus`,40 AS `radius`
    UNION ALL SELECT 920048007,990007,5200.0,-3360.0,1636.0,2296,100
    UNION ALL SELECT 920048008,990007,5470.0,-3425.0,1565.0,2296,100
    UNION ALL SELECT 920048009,990008,4896.20,-2036.68,1127.64,2297,40
    UNION ALL SELECT 920048010,990009,5231.2,-1224.0,1375.66,2298,50
    UNION ALL SELECT 920048011,990009,5126.06,-1877.91,1353.07,2298,50
    UNION ALL SELECT 920048012,990010,5021.3,-1862.0,1328.03,2304,30
    UNION ALL SELECT 920048013,990011,5531.6,-2779.2,1559.24,2302,25
) s
JOIN `gameobject_template` t ON t.`entry`=s.`entry` AND t.`type`=8 AND t.`Data0`=s.`focus` AND t.`Data1`=s.`radius`
WHERE NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`guid`=s.`guid`)
  AND NOT EXISTS (SELECT 1 FROM `gameobject` g WHERE g.`id`=s.`entry` AND g.`map`=1
    AND POW(g.`position_x`-s.`x`,2)+POW(g.`position_y`-s.`y`,2)<400);

-- Use the client's runeshard signal event, rather than requiring an out-of-range boss hit.
DELETE FROM `spell_script_names` WHERE `spell_id`=1298707 AND `ScriptName`='classic_spell_forever_explosive_runeshard';
DELETE FROM `event_script_names` WHERE `Id`=104608 AND `ScriptName`='classic_event_forever_explosive_runeshard';
INSERT INTO `event_script_names` (`Id`,`ScriptName`) VALUES (104608,'classic_event_forever_explosive_runeshard');
