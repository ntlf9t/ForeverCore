-- Quest 95273: approximate the tonic event at the recorded Deadwood Den pool.
DELETE FROM `spell_script_names` WHERE `spell_id`=1293800 AND `ScriptName`='classic_spell_forever_barkskin_purification_tonic';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1293800,'classic_spell_forever_barkskin_purification_tonic');
