-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='你在山上四处奔走的时候，我实在忍不住还想请你帮个小忙……\n\n你看到下面山坡上那些到处都是的邪能灌木和植物了吗？事实证明它们很容易燃烧，这有好处，也有坏处。它们能方便地用作小熔炉的燃料，但缠在一起时也可能卡住齿轮……或者缠住靴带！\n\n下山时帮我减少一些，等它们干了，我会亲自去捡。'
WHERE `ID`=92594 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们试过很多次离开，却总是被拉回来保卫我们的兄弟姐妹。防御物资越来越少，是时候补充了。\n\n今天我们需要箭。好多好多箭。\n\n找到那些美丽的大鸟，把它们的长羽毛带回来，用来做射得直的箭。'
WHERE `ID`=92609 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<芬维克努力前后摇晃，试图让自己荡起来。>\n\n嘿！嘿，你！请拿根棍子，看看能不能够到我，好吗？我被困在这里太久，背带都把我勒疼了！我有好东西——很棒的东西——要与你分享！芬维克·拨条从不许下空头承诺！\n\n发射台上那个生锈的兄弟才是那个显然把火箭发射能力算错了的家伙！他才是满嘴空话的先生！\n\n<芬维克没能抓到够不着的东西。>'
WHERE `ID`=92702 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='维罕现在把大树枝桠下的诺达希尔小屋据为巢穴。是时候对这魔法进行最终考验了。\n\n拿着法杖对付维罕，驱散保护他的魔法，让他接受正义的审判！'
WHERE `ID`=92833 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='这腐化……渗进了我的枝干，我的根。我不是唯一受害的古树。其他古树……也感受到了腐化。\n\n我最老的朋友之一……裂皮……腐化摧毁了他，使他变成充满愤怒和痛苦的生物。现在……救他已经太迟了。\n\n去东边被污染的水池……击打那棵腐化的树，他就会出现。\n\n拿着这颗种子……事成之后，把它种在他的残骸里。用心照料……这份悲伤中仍能生长出美好的东西。'
WHERE `ID`=92959 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='东边仍有残存的恶魔。其中有一些地狱般的野兽，蹂躏我们的同族，吸取他们的力量，再用这力量对付我们的盟友。\n\n潜入它们的营地，找到并杀死这些野兽。取回所有剩下的样本。\n\n也许我们能从中学到些什么。'
WHERE `ID`=92960 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='荒野之王或许在人手上占优势，但我们可以用战术胜过他。\n\n为周围山丘上有生命的哨兵之石注入力量，它们能替我们追踪黑棘的动向。北面的山脊、南面的山坡和西面的高地都有耗尽能量的石头，它们感知到你的盟友气息后便会激活。\n\n行动时小心些，黑棘巡逻队挤满了这些道路，也正因为他们在此活动，我们才必须严密监视这片土地。'
WHERE `ID`=93127 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='连番战斗之后，我们又从诺达希尔小屋撤退，眼下这边的人手严重不足。\n\n如果你要往返这里和永望镇，我有些邮件需要送到镇上分发，我们也需要把积压在那里的邮件带回来。我已经备好一摞包裹，等着运送，如果你愿意帮忙就太好了。'
WHERE `ID`=93197 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='既然你已经找回了所有邮件，就可以把它们全带回海加尔山了！\n\n应该没问题吧？'
WHERE `ID`=93269 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='一个结实的背包躺在多刺的灌木间，里面塞满了生存装备和无线电接收器。其中一台无线电上的指示灯正闪烁着。\n\n你伸手去拿背包，绑在包上的无线电嗡的一声响了起来。\n\n“飞行员在场！侏儒定位系统正在建立上行连接！\n\n确认即将发放的物品：飞行员生存套装，三日份，均码，数量一。\n\n请稍候，待安全装置安全释放后再打开。”'
WHERE `ID`=93383 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你要把回程邮件带回海加尔山，是吧？有个小问题……\n\n你瞧，几天前有人经过这里，把待发的邮件洗劫一空！大概是想从信里找钱。他跑到这北边的山里，之后就再也没回来。说不定被雪人之类的东西撕碎了！\n\n总之，如果你想把邮件带回去，就得先去把它们找回来！'
WHERE `ID`=93406 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们需要加强这里的防御，可我们没有足够的资源修筑工事。不过，大自然的馈赠应有尽有。\n\n去森林里寻找荆棘丛，把种子带回来。凭借自然的力量，我们可以种出自己的防御。'
WHERE `ID`=93407 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`=REPLACE(`QuestDescription`,'维汉','维罕')
WHERE `ID` IN (90647,92171) AND `locale`='zhCN' AND `QuestDescription` LIKE '%维汉%';

COMMIT;
