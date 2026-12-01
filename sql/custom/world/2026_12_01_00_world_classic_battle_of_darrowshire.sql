-- Quest 5721: The Battle of Darrowshire.
-- The Relic Bundle previously had no gameobject script, so using it only consumed the item.
UPDATE `gameobject_template`
SET `ScriptName` = 'classic_go_darrowshire_trigger'
WHERE `entry` = 177526;

-- Joseph gives the conversation objective after Redpath the Corrupted is defeated.
UPDATE `creature_template`
SET `AIName` = '', `ScriptName` = 'classic_npc_joseph_redpath'
WHERE `entry` = 10936;
