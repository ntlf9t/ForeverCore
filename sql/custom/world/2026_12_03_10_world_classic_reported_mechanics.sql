-- Fix the reported Classic quest-chain and instance mechanics.

-- Dragonspine Door: direct use is handled by the instance script and still requires the Seal of Ascension.
UPDATE `gameobject_template`
SET `ScriptName` = 'classic_go_blackrock_entrance_door'
WHERE `entry` = 164725;

-- Completing Scarlet Subterfuge immediately offers In Dreams from Tirion Fordring.
UPDATE `quest_template`
SET `RewardNextQuest` = 5944
WHERE `ID` = 5862;

-- Aurius' Reckoning: continue the linked 30% HP action chain with the converted
-- Aurius script instead of leaving him friendly but stationary.
UPDATE `smart_scripts`
SET `link` = 18
WHERE `entryorguid` = 10917 AND `source_type` = 0 AND `id` = 13;

INSERT INTO `smart_scripts`
    (`entryorguid`, `source_type`, `id`, `link`, `Difficulties`, `event_type`, `event_phase_mask`, `event_chance`,
     `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`,
     `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`,
     `action_param5`, `action_param6`, `action_param7`, `action_param_string`, `target_type`, `target_param1`,
     `target_param2`, `target_param3`, `target_param4`, `target_param_string`, `target_x`, `target_y`,
     `target_z`, `target_o`, `comment`)
VALUES
    (10917, 0, 18, 0, '', 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 80, 950001266, 2, 0, 0, 0, 0, 0, '', 1, 0, 0, 0, 0, '', 0, 0, 0, 0,
     'Aurius - Linked - Run 30 pct surrender movement script')
ON DUPLICATE KEY UPDATE
    `link` = VALUES(`link`),
    `Difficulties` = VALUES(`Difficulties`),
    `event_type` = VALUES(`event_type`),
    `event_phase_mask` = VALUES(`event_phase_mask`),
    `event_chance` = VALUES(`event_chance`),
    `event_flags` = VALUES(`event_flags`),
    `event_param1` = VALUES(`event_param1`),
    `event_param2` = VALUES(`event_param2`),
    `event_param3` = VALUES(`event_param3`),
    `event_param4` = VALUES(`event_param4`),
    `event_param5` = VALUES(`event_param5`),
    `event_param_string` = VALUES(`event_param_string`),
    `action_type` = VALUES(`action_type`),
    `action_param1` = VALUES(`action_param1`),
    `action_param2` = VALUES(`action_param2`),
    `action_param3` = VALUES(`action_param3`),
    `action_param4` = VALUES(`action_param4`),
    `action_param5` = VALUES(`action_param5`),
    `action_param6` = VALUES(`action_param6`),
    `action_param7` = VALUES(`action_param7`),
    `action_param_string` = VALUES(`action_param_string`),
    `target_type` = VALUES(`target_type`),
    `target_param1` = VALUES(`target_param1`),
    `target_param2` = VALUES(`target_param2`),
    `target_param3` = VALUES(`target_param3`),
    `target_param4` = VALUES(`target_param4`),
    `target_param_string` = VALUES(`target_param_string`),
    `target_x` = VALUES(`target_x`),
    `target_y` = VALUES(`target_y`),
    `target_z` = VALUES(`target_z`),
    `target_o` = VALUES(`target_o`),
    `comment` = VALUES(`comment`);
