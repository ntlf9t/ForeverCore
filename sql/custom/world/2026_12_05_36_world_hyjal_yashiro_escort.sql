-- Quest 96983 requires an event as well as Xarkul's kill objective.
-- The original event is unknown; the script uses a personal follower and
-- grants the event when the follower is near the player after the kill.
UPDATE `creature_template`
SET `ScriptName`='classic_npc_forever_yashiro'
WHERE `entry`=267121 AND `ScriptName`='' AND `AIName`='';
