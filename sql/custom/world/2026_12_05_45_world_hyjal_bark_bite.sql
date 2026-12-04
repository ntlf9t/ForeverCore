-- Bark Bite: the poultice selects Fraxinus and grants the quest's soothing credit.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=1246026 AND `SourceGroup`=1 AND `ConditionTypeOrReference`=31 AND `ConditionValue1`=3 AND `ConditionValue2`=248366;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`)
VALUES (13,1,1246026,0,0,31,0,3,248366,0,'Herbal Soil Poultice targets Fraxinus');

DELETE FROM `spell_script_names` WHERE `spell_id`=1246026 AND `ScriptName`='classic_spell_forever_herbal_soil_poultice';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1246026,'classic_spell_forever_herbal_soil_poultice');
