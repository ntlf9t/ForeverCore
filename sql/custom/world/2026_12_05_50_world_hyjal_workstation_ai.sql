-- The vessel and slime workstation markers already have SmartAI spell-hit
-- credit rows, but their templates do not enable SmartAI.
UPDATE `creature_template` SET `AIName`='SmartAI'
WHERE `entry` IN (263806,264352) AND `AIName`='' AND `ScriptName`='';
