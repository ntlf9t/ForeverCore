-- Quest 91696 requires an event, but its giver had no escort or event script.
-- The original route is unknown; the script uses a personal follower and
-- grants the event when it reaches the quest ender with the player nearby.
UPDATE `creature_template`
SET `ScriptName`='classic_npc_forever_barkskin_matriarch'
WHERE `entry`=244425 AND `ScriptName`='' AND `AIName`='';
