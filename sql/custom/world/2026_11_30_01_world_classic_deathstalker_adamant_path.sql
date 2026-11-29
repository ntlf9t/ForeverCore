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
