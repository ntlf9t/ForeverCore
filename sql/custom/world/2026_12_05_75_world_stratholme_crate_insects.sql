-- All 80 insect crates (176304) already have a colocated, independently spawned
-- 175535 proximity trap. Its SmartAI deactivates the crate when sprung.
UPDATE `gameobject_template` SET `Data7` = 0 WHERE `entry` = 176304 AND `type` = 3 AND `Data7` = 175535;

-- 16369 summons at the caster. Spawn at the triggering player's feet, outside
-- the crate, and pass that player to the insects' Just Summoned event.
UPDATE `gameobject_template` SET `Data16` = 1 WHERE `entry` = 175535 AND `type` = 6 AND `Data3` = 16369 AND `Data16` = 0;
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 8192 WHERE `entry` = 10461;
UPDATE `smart_scripts` SET `link` = 2 WHERE `entryorguid` = 10461 AND `source_type` = 0 AND `id` = 1
  AND `event_type` = 54 AND `action_type` = 8 AND `action_param1` = 2 AND `link` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`event_chance`,`action_type`,`target_type`,`comment`)
SELECT 10461,0,2,61,100,49,7,'Plagued Insect - After becoming aggressive - Attack summoning player'
FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `smart_scripts` WHERE `entryorguid` = 10461 AND `source_type` = 0 AND `id` = 2);
