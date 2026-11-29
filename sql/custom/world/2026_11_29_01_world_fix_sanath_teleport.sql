-- Sanath's reward teleports to Archmage Xylem stopped working on the retail spell backend.
-- Move the transport into SmartAI and keep all three quest entry points consistent.
UPDATE `creature_template`
SET `AIName` = 'SmartAI'
WHERE `entry` = 8395;

UPDATE `quest_template`
SET `RewardSpell` = 0
WHERE `ID` IN (3381, 3503, 8250);

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 8395 AND `source_type` = 0 AND `id` BETWEEN 20 AND 22;

INSERT INTO `smart_scripts`
(`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`,
 `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`,
 `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`,
 `action_param3`, `action_param4`, `action_param5`, `action_param6`, `action_param7`,
 `action_param_string`, `target_type`, `target_param1`, `target_param2`, `target_param3`,
 `target_param4`, `target_param_string`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`)
VALUES
(8395, 0, 20, 0, '', 20, 0, 100, 0, 3381, 0, 0, 0, 0, '', 62, 1, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 3982.08, -4768.00, 304.82, 1.90, 'Sanath Lim-yo - A Meeting with the Master rewarded - Teleport to Archmage Xylem'),
(8395, 0, 21, 0, '', 20, 0, 100, 0, 3503, 0, 0, 0, 0, '', 62, 1, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 3982.08, -4768.00, 304.82, 1.90, 'Sanath Lim-yo - Meeting with the Master rewarded - Teleport to Archmage Xylem'),
(8395, 0, 22, 0, '', 20, 0, 100, 0, 8250, 0, 0, 0, 0, '', 62, 1, 0, 0, 0, 0, 0, 0, '', 7, 0, 0, 0, 0, '', 3982.08, -4768.00, 304.82, 1.90, 'Sanath Lim-yo - Magecraft rewarded - Teleport to Archmage Xylem');
