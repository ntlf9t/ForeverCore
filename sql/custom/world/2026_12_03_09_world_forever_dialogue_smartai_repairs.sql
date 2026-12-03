-- Dialogue localization from the client's hotfix broadcast text and SmartAI integrity repairs.
-- No external site is queried: all source text and script rows already exist in this repository's databases/SQL.

INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`)
SELECT o.`MenuID`,o.`OptionID`,'zhCN',
       COALESCE(NULLIF(b.`Text_lang`,''),o.`OptionText`),
       COALESCE(NULLIF(bb.`Text_lang`,''),o.`BoxText`)
FROM `gossip_menu_option` o
JOIN `creature_template_gossip` tg ON tg.`MenuID` = o.`MenuID`
JOIN `creature` c ON c.`id` = tg.`CreatureID`
LEFT JOIN hotfixes.`broadcast_text_locale` b ON b.`ID` = o.`OptionBroadcastTextID` AND b.`locale` = 'zhCN'
LEFT JOIN hotfixes.`broadcast_text_locale` bb ON bb.`ID` = o.`BoxBroadcastTextID` AND bb.`locale` = 'zhCN'
LEFT JOIN `gossip_menu_option_locale` l
  ON l.`MenuID` = o.`MenuID` AND l.`OptionID` = o.`OptionID` AND l.`Locale` = 'zhCN'
WHERE (COALESCE(NULLIF(b.`Text_lang`,''),'') <> ''
   OR COALESCE(NULLIF(bb.`Text_lang`,''),'') <> '')
   AND (l.`MenuID` IS NULL
     OR (l.`OptionText` = '' AND COALESCE(NULLIF(b.`Text_lang`,''),'') <> '')
     OR (l.`BoxText` = '' AND COALESCE(NULLIF(bb.`Text_lang`,''),'') <> ''))
GROUP BY o.`MenuID`,o.`OptionID`,o.`OptionText`,o.`BoxText`,b.`Text_lang`,bb.`Text_lang`
ON DUPLICATE KEY UPDATE
  `OptionText` = IF(VALUES(`OptionText`) = '', `gossip_menu_option_locale`.`OptionText`, VALUES(`OptionText`)),
  `BoxText` = IF(VALUES(`BoxText`) = '', `gossip_menu_option_locale`.`BoxText`, VALUES(`BoxText`));

INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`)
SELECT t.`CreatureID`,t.`GroupID`,t.`ID`,'zhCN',b.`Text_lang`
FROM `creature_text` t
JOIN `creature` c ON c.`id` = t.`CreatureID`
JOIN hotfixes.`broadcast_text_locale` b ON b.`ID` = t.`BroadcastTextId` AND b.`locale` = 'zhCN'
LEFT JOIN `creature_text_locale` l
  ON l.`CreatureID` = t.`CreatureID` AND l.`GroupID` = t.`GroupID` AND l.`ID` = t.`ID` AND l.`Locale` = 'zhCN'
WHERE b.`Text_lang` <> ''
  AND (l.`CreatureID` IS NULL OR l.`Text` = '')
GROUP BY t.`CreatureID`,t.`GroupID`,t.`ID`,b.`Text_lang`
ON DUPLICATE KEY UPDATE
  `Text` = IF(VALUES(`Text`) = '', `creature_text_locale`.`Text`, VALUES(`Text`));

-- These spawned templates had no template or GUID SmartAI after the later cleanup passes and no C++ ScriptName.
-- Leaving SmartAI set would make the server instantiate an empty SmartAI instead of CreatureAI/default behavior.
UPDATE `creature_template` SET `AIName` = ''
WHERE `entry` IN (6233,8923,12999) AND NOT EXISTS
  (SELECT 1 FROM `smart_scripts` s WHERE s.`source_type` = 0 AND (s.`entryorguid` = `creature_template`.`entry`
    OR s.`entryorguid` IN (SELECT -c.`guid` FROM `creature` c WHERE c.`id` = `creature_template`.`entry`)));

UPDATE `gameobject_template` SET `AIName` = ''
WHERE `entry` IN (164820,164821,164822,164823,164824,164825) AND NOT EXISTS
  (SELECT 1 FROM `smart_scripts` s WHERE s.`source_type` = 1 AND (s.`entryorguid` = `gameobject_template`.`entry`
    OR s.`entryorguid` IN (SELECT -g.`guid` FROM `gameobject` g WHERE g.`id` = `gameobject_template`.`entry`)));

-- Later template restoration removed these verified rows. Restore the minimal original mechanics.
DELETE FROM `smart_scripts`
WHERE `source_type` = 0 AND `entryorguid` IN (255699,262299,262300);
INSERT INTO `smart_scripts`
(`entryorguid`,`source_type`,`id`,`link`,`Difficulties`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,
 `event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,
 `action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`action_param7`,
 `action_param_string`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_param4`,`target_param_string`,
 `target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(255699,0,0,0,'',4,0,100,0,0,0,0,0,0,'',11,7165,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Lordaeron Captain - On Aggro - Cast 7165 (Battle Stance) on Self'),
(255699,0,1,0,'',0,0,100,0,4000,7000,8000,12000,0,'',11,5532,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Lordaeron Captain - In Combat - Cast 5532 (Cleave) on Victim'),
(255699,0,2,0,'',0,0,100,0,6000,10000,12000,18000,0,'',11,9080,0,0,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Lordaeron Captain - In Combat - Cast 9080 (Hamstring) on Victim'),
(262299,0,0,1,'',2,0,100,1,0,20,0,0,0,'',11,8599,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastgrotto Gorilla - In Combat - Cast Enrage on Self'),
(262299,0,1,0,'',61,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Eastgrotto Gorilla - Enrage - Say Line 0'),
(262300,0,0,1,'',2,0,100,1,0,20,0,0,0,'',11,8599,0,0,0,0,0,0,'',1,0,0,0,0,'',0,0,0,0,'Eastgrotto Dweller - In Combat - Cast Enrage on Self'),
(262300,0,1,0,'',61,0,100,0,0,0,0,0,0,'',1,0,0,1,0,0,0,0,'',2,0,0,0,0,'',0,0,0,0,'Eastgrotto Dweller - Enrage - Say Line 0');
