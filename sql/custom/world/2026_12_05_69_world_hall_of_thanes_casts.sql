-- Deploy with classic_boss_hot_plunder. EG Link build 71139: 5 Plunder pulls,
-- 6 successful Charges, 9 Knock Aways and 5 Crush Armors. The recording does
-- not identify Charge targets; prefer the victim, then another eligible player.
-- Data from Efficient Games (https://efficient.games), licensed under CC BY 4.0.
UPDATE `creature_template` SET `AIName`='', `ScriptName`='classic_boss_hot_plunder' WHERE `entry`=261311;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=261311 AND `id` IN (0,1,2,3);

-- Repeated ranged attacks: hold position on a successful cast, chase on
-- range/LOS failure. Do not apply combat movement to the self-targeted summon.
UPDATE `smart_scripts` SET `action_param2`=`action_param2` | 64
WHERE `source_type`=0 AND `event_type`=0 AND `action_type`=11 AND `target_type`=2
AND (`entryorguid`,`action_param1`) IN ((263397,1294260),(263438,20793));

-- Combust has 40 yd range in SpellRange. Select from eligible combat players
-- rather than repeatedly trying someone outside that range.
UPDATE `smart_scripts` SET `target_param1`=40
WHERE `entryorguid`=261316 AND `source_type`=0 AND `action_type`=11 AND `action_param1`=1293228 AND `target_type`=5;
