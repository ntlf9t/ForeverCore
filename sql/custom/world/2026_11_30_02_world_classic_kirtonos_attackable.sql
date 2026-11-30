-- Kirtonos starts immune while the brazier intro runs. The engage event made
-- him aggressive after four seconds, but left UNIT_FLAG_IMMUNE_TO_PC set.

DELETE `target` FROM `smart_scripts` `target`
JOIN `smart_scripts` `source` ON `source`.`entryorguid` = `target`.`entryorguid`
  AND `source`.`source_type` = `target`.`source_type` AND `source`.`id` = `target`.`id`
  AND `source`.`link` = 0 AND `source`.`action_type` = 8
WHERE `target`.`entryorguid` = 10506 AND `target`.`source_type` = 0
  AND `target`.`id` = 13 AND `target`.`link` = 14;

UPDATE `smart_scripts`
SET `link` = 14
WHERE `entryorguid` = 10506
  AND `source_type` = 0
  AND `id` = 13
  AND `action_type` = 8;

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 10506 AND `source_type` = 0 AND `id` = 14;

INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`,
 `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`,
 `event_param2`, `event_param3`, `event_param4`, `event_param5`,
 `event_param_string`, `action_type`, `action_param1`, `action_param2`,
 `action_param3`, `action_param4`, `action_param5`, `action_param6`,
 `action_param7`, `action_param_string`, `target_type`, `target_param1`,
 `target_param2`, `target_param3`, `target_param4`, `target_param_string`,
 `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(10506, 0, 14, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '',
 144, 0, 0, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '',
 0.0000, 0.0000, 0.0000, 0.0000,
 'Kirtonos the Herald - Summon complete - Remove immunity to players');
