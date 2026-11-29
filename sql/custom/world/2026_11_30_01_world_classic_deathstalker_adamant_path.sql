-- Shadowfang Keep: Deathstalker Adamant (3849) must leave his cell after the gossip trigger.
-- The 820038490 waypoints are valid against the extracted map 33 navmesh, including the
-- courtyard-door crossing. Open cell door 30032445 before starting the path so the
-- generated route cannot be initialized while the dynamic door is still blocking it.

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 950000305 AND `source_type` = 9 AND `id` IN (0, 1, 2, 3);

INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`,
 `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`,
 `event_param2`, `event_param3`, `event_param4`, `event_param5`,
 `event_param_string`, `action_type`, `action_param1`, `action_param2`,
 `action_param3`, `action_param4`, `action_param5`, `action_param6`,
 `action_param7`, `action_param_string`, `target_type`, `target_param1`,
 `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
 `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(950000305, 9, 0, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '',
 83, 1, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '',
 0.0000, 0.0000, 0.0000, 0.0000,
 'Deathstalker Adamant: remove gossip flag before escort'),
(950000305, 9, 1, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '',
 147, 8, 0, 0, 0, 0, 0, 0, '', 14, 30032445, 18934, 0, 0, '',
 0.0000, 0.0000, 0.0000, 0.0000,
 'Deathstalker Adamant: open cell door before moving'),
(950000305, 9, 2, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '',
 53, 0, 820038490, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '',
 0.0000, 0.0000, 0.0000, 0.0000,
 'Deathstalker Adamant: start courtyard path'),
(950000305, 9, 3, 0, '', 0, 0, 100, 0, 0, 0, 0, 0, 0, '',
 1, 0, 0, 1, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '',
 0.0000, 0.0000, 0.0000, 0.0000,
 'Deathstalker Adamant: say escort greeting');

-- The converted VMaNGOS path used two upper-floor points separated by a WMO
-- wall. MMap routing consequently sent Adamant down and back up the staircase,
-- visibly clipping the wall. Use the connected lower corridor and ramp, then
-- retrace that exact route after opening the courtyard door.
DELETE FROM `waypoint_path_node`
WHERE `PathId` = 820038490 AND `NodeId` BETWEEN 5 AND 30;

INSERT INTO `waypoint_path_node`
(`PathId`, `NodeId`, `PositionX`, `PositionY`, `PositionZ`, `Orientation`, `Delay`) VALUES
(820038490, 5, -245.8670, 2133.3330, 81.4280, NULL, 0),
(820038490, 6, -234.6670, 2133.3330, 81.4280, NULL, 0),
(820038490, 7, -233.3330, 2133.3330, 83.4020, NULL, 0),
(820038490, 8, -234.3000, 2140.2000, 88.4000, NULL, 0),
(820038490, 9, -235.6380, 2149.2300, 90.5870, NULL, 0),
(820038490, 10, -237.1880, 2151.9500, 90.6240, NULL, 0),
(820038490, 11, -239.6510, 2155.9800, 90.6240, NULL, 12000),
(820038490, 12, -237.1880, 2151.9500, 90.6240, NULL, 0),
(820038490, 13, -235.6380, 2149.2300, 90.5870, NULL, 0),
(820038490, 14, -234.3000, 2140.2000, 88.4000, NULL, 0),
(820038490, 15, -233.3330, 2133.3330, 83.4020, NULL, 0),
(820038490, 16, -234.6670, 2133.3330, 81.4280, NULL, 0),
(820038490, 17, -245.8670, 2133.3330, 81.4280, NULL, 0),
(820038490, 18, -253.8980, 2130.8700, 81.1790, NULL, 0),
(820038490, 19, -254.1290, 2123.4500, 81.1790, NULL, 0),
(820038490, 20, -255.0490, 2119.3900, 81.1790, NULL, 0),
(820038490, 21, -250.9230, 2116.2600, 81.1790, NULL, 0);

UPDATE `smart_scripts`
SET `event_param1` = 21,
    `comment` = 'Deathstalker Adamant: despawn after returning down the cell staircase'
WHERE `entryorguid` = 3849
  AND `source_type` = 0
  AND `id` = 4
  AND `event_type` = 40
  AND `event_param1` = 30
  AND `event_param2` = 820038490;
