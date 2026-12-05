-- Hall of Thanes: request and turn-in dialogue for the five dungeon quests.
-- The quest log, objective items and rewards are already populated.
INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`) VALUES
(96393,'zhCN','说吧，铁炉堡有什么能帮上你的？'),
(96403,'zhCN','<汤姆看向你手里的东西，不自觉地搓了搓手。>'),
(98423,'zhCN','$c，你在地下宝库找到了什么？')
ON DUPLICATE KEY UPDATE `CompletionText`=IF(COALESCE(`CompletionText`,'')='',VALUES(`CompletionText`),`CompletionText`);

INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`) VALUES
(96393,'zhCN','黑铁矮人竟挖到了铁炉堡脚底下！幸好你拿下了他们的指挥官。我会派守卫清剿残兵，把缺口封死。$B$B收下这份谢礼吧，$c。再见到法森，替我告诉那老家伙：别老让人传话，亲自来喝一杯！'),
(96394,'zhCN','这下大厅里总算清静了。下次再有人拿闹鬼当借口，不肯进去当值，我可不答应。'),
(96395,'zhCN','我的……领主……终于……安息了……$B$B谢谢……$B$B现在……我也能……安息了……'),
(96403,'zhCN','说好的报酬，一分不少！现在让我瞧瞧这批赃——咳，瞧瞧失而复得的传家宝。$B$B我得赶紧估个……不，编个目，好让每一件都能物归原主。'),
(98423,'zhCN','三锤之战后，我的先祖玛多兰成了铁炉堡的铜须国王。这块石板记下的，就是战后议定的和平条款。$B$B看这里：铜须和蛮锤都留下了签名，唯独没有黑铁。谢谢你把这段历史带回铁炉堡，$c。')
ON DUPLICATE KEY UPDATE `RewardText`=IF(COALESCE(`RewardText`,'')='',VALUES(`RewardText`),`RewardText`);
