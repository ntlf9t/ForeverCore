-- 94556 is an event quest. Leave the permanent questgiver at the start;
-- the accepting player summons a personal follower for the trip to Clugfist.
UPDATE `creature_template` SET `AIName`='SmartAI'
WHERE `entry`=258048 AND `AIName`='' AND `ScriptName`='';

DELETE FROM `smart_scripts` WHERE `entryorguid`=258048 AND `source_type`=0 AND `id` IN (0,1,2);
INSERT INTO `smart_scripts`
    (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_chance`,`event_param1`,
     `action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`target_type`,`comment`) VALUES
(258048,0,0,0,19,100,94556,12,258048,1,1200000,0,3,1,'Jom-jom - Quest accepted - Player summons personal escort'),
(258048,0,1,2,54,100,0,83,2,0,0,0,0,1,'Jom-jom - On summon - Remove questgiver flag from follower'),
(258048,0,2,0,61,100,0,29,2,180,255829,94556,1,7,'Jom-jom - Linked - Follow summoner to Clugfist and grant group event credit');

INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogDescription`,`QuestDescription`) VALUES
(94556,'zhCN','护送乔姆-乔姆前往博尔德罗克，找到克鲁格菲斯特。','乔姆-乔姆来找朋友。现在乔姆-乔姆想回家。')
ON DUPLICATE KEY UPDATE
    `LogDescription`=IF(COALESCE(`LogDescription`,'')='',VALUES(`LogDescription`),`LogDescription`),
    `QuestDescription`=IF(COALESCE(`QuestDescription`,'')='',VALUES(`QuestDescription`),`QuestDescription`);
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`) VALUES (94556,'zhCN','嗯？')
ON DUPLICATE KEY UPDATE `CompletionText`=IF(COALESCE(`CompletionText`,'')='',VALUES(`CompletionText`),`CompletionText`);
INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`) VALUES
(94556,'zhCN','小不点救了乔姆-乔姆，嗯？$B$B小不点是朋友。')
ON DUPLICATE KEY UPDATE `RewardText`=IF(COALESCE(`RewardText`,'')='',VALUES(`RewardText`),`RewardText`);
