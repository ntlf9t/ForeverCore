-- Betrayed (3506): activating an Arcane Focusing Crystal summons Magus Rimtori.
-- Convert the old event_scripts 3241 hook to SmartGameObjectAI so the interaction
-- is driven by the goober's GO_ACTIVATED state instead of the legacy event id.
UPDATE `gameobject_template`
SET `AIName` = 'SmartGameObjectAI', `Data2` = 0
WHERE `entry` = 150140;

DELETE FROM `smart_scripts` WHERE `entryorguid` = 150140 AND `source_type` = 1;
INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`,
 `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`,
 `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`,
 `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
 `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`,
 `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES
(150140, 1, 0, 1, '', 70, 0, 100, 0, 2, 0, 0, 0, 0, '', 67, 1, 5000, 5000, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Arcane Focusing Crystal - On activation - Start Blood Elf Defender timer'),
(150140, 1, 1, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 67, 2, 20000, 20000, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0, 'Arcane Focusing Crystal - Linked - Start Magus Rimtori timer'),
(150140, 1, 2, 0, '', 59, 0, 100, 0, 1, 0, 0, 0, 0, '', 12, 8581, 1, 600000, 0, 0, 0, 0, '', 8, 0, 0, 0, 0, '', 4279.11, -6295.57, 95.56, 0.05, 'Arcane Focusing Crystal - After five seconds - Summon Blood Elf Defender'),
(150140, 1, 3, 0, '', 59, 0, 100, 0, 2, 0, 0, 0, 0, '', 12, 8578, 1, 900000, 0, 0, 0, 0, '', 8, 0, 0, 0, 0, '', 4279.11, -6295.57, 95.56, 0.05, 'Arcane Focusing Crystal - After twenty seconds - Summon Magus Rimtori');
