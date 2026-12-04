-- Community translations for the three restored Hyjal quests.
-- Source: Efficient Games WoW Forever 1.60.1 quest and dialogue snapshots,
-- https://efficient.games/ (CC BY 4.0); existing translations are preserved.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='有所索取，就应有所回报。这便是生命的循环。

你做得很好，$n。多亏了你的努力，山上的野生动物才能继续繁衍生息。

现在，是时候将这些未用的遗骸归还大地，以表达我们对这片土地的敬意。

带上这捆遗骸，前往西边的祭坛。那是一对朴素的立石，你应该能认出它们。仪式完成后再回来找我。'
WHERE `ID`=95611 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='我已经将这些气味浓烈的树脂压实了。拿上制好的熏香，站到污染者倒下后留下的遗骸前。

当烟雾升起时，念诵咒语。我们不是要驱逐残留之物，而是要安定心神。他的面容仍承载着恐怖的记忆，至今仍会令逗留太久的人心生畏惧。

让烟雾带来平静与决心，保护心灵免于恐惧，让经过此地的人记住胜利，而非恐怖。'
WHERE `ID`=96302 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='我是塞纳里奥议会的德鲁伊，正沿着漫长的道路前行，向伟大的世界之树致敬。我低估了攀登的艰难，而出没在山坡上的有翼猎手也让我不得不小心行事。这些古老的废墟为我提供了庇护，我便在此歇脚。

这里适合献上一份简朴的祭礼，但任何仪式都不能缺少活水。如果你愿意，请到前方的瀑布帮我装满葫芦。

回来时，请告诉我你走过的道路，以及沿途发生的事。'
WHERE `ID`=96979 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES
(96302,'zhCN','这既是一项光荣的任务，也是一项必须完成的任务。你不必急着行动；事先仔细冥想，反而能让心灵平静。专注的意志会让仪式更加有效。',0),
(96979,'zhCN','我得多花些时间适应山地。稀薄的空气对身体的要求很高。',0)
ON DUPLICATE KEY UPDATE `CompletionText`=IF(`CompletionText` IS NULL OR `CompletionText`='',VALUES(`CompletionText`),`CompletionText`);

INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES
(95611,'zhCN','生命弥足珍贵，不应被浪费。一切帮助我们生存的事物，都会通过我们延续下去。

如今，你也是这座山的一部分了。你已融入它的循环，它也成为了你的一部分。

感谢你表达的敬意。我们的世界历经动荡，这些简单的举动提醒我们，世间仍有值得我们敬重的事物。',0),
(96302,'zhCN','我感觉到净化仪式已经完成。现在我们都能更安心地呼吸了。',0),
(96979,'zhCN','只要沿着路走，前方就很安全？鹰身人正是我想避开的敌人。

谢谢你，也谢谢你帮我装满葫芦。希望你在瀑布边时，也抽空让自己清爽了一番。

等我举行祝福仪式时，我会用这些水向这座山的过去和守护它的灵魂致敬。',0)
ON DUPLICATE KEY UPDATE `RewardText`=IF(`RewardText` IS NULL OR `RewardText`='',VALUES(`RewardText`),`RewardText`);

COMMIT;
