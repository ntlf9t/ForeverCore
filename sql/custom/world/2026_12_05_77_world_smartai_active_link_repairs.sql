-- Restore the Gnomeregan defender's missing melee-range source event.
-- A nonzero repeat keeps it available when the target moves back into range.
INSERT INTO `smart_scripts`
  (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_param1`,`event_param2`,
   `event_param3`,`event_param4`,`action_type`,`action_param1`,`target_type`,`comment`)
SELECT 6223,0,5,6,9,100,0,5,500,500,40,1,1,'Leprous Defender - In Melee Range - Set Melee Sheath'
WHERE NOT EXISTS
  (SELECT 1 FROM `smart_scripts` WHERE `entryorguid`=6223 AND `source_type`=0 AND `id`=5)
  AND EXISTS
  (SELECT 1 FROM `smart_scripts` WHERE `entryorguid`=6223 AND `source_type`=0 AND `id`=6
    AND `event_type`=61 AND `action_type`=20 AND `action_param1`=1);

-- Generic enrage emote, used when the restored enrage scripts have no group 0 text.
INSERT INTO `creature_text`
  (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`comment`)
SELECT t.`entry`,0,0,'%s becomes enraged!',16,0,100,'Eastgrotto - Enrage emote'
FROM `creature_template` t
WHERE t.`entry` IN (262299,262300)
  AND NOT EXISTS (SELECT 1 FROM `creature_text` c WHERE c.`CreatureID`=t.`entry` AND c.`GroupID`=0);

INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`)
SELECT c.`CreatureID`,0,0,'zhCN','%s变得愤怒了！'
FROM `creature_text` c
WHERE c.`CreatureID` IN (262299,262300) AND c.`GroupID`=0 AND c.`ID`=0
  AND c.`Text`='%s becomes enraged!' AND c.`BroadcastTextId`=0
  AND NOT EXISTS
  (SELECT 1 FROM `creature_text_locale` l WHERE l.`CreatureID`=c.`CreatureID`
    AND l.`GroupID`=0 AND l.`ID`=0 AND l.`Locale`='zhCN');
