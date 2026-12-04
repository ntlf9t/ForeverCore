-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='你侦察了周边地区，证明自己既有用又值得信任，足以加入我们的行动。\n\n我在这里代表军情七处，为联盟获取至关重要的情报。不是随便什么人都能知道这些事，注意保密。\n\n一个名为黑棘契约的德鲁伊教派已在附近扎根，他们为一个自称荒野之王的存在效力。\n\n找到这位“荒野之王”的领地并标记出来，这样我们就能向暴风城作出确切的报告。'
WHERE `ID`=96494 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='古旧的剑鞘上装饰着雕刻的图案和标记，与战争老兵所说的描述相符。下方大地的壮丽景色令人叹为观止。\n\n也许只要把剑鞘握在手中，回想老兵的话，就能将灵魂唤回这段记忆。'
WHERE `ID`=96550 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='那座瞭望塔的碎石下有一个补给箱，是世界开始燃烧时我们匆忙埋下的。我们从海加尔山带走的那点东西还在那里。拿去吧——这是你应得的。\n\n那股牵引越来越强……这座山不再像从前那样留住我。我不知道我们是否还能再说话。\n\n因为你，我想起了我曾是谁，也想起了我们曾是谁。带着我的谢意离开吧，让这个灵魂终于得到安宁。'
WHERE `ID`=96558 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='每位侏儒试飞员都知道，飞上广阔的天空时，必须为最糟糕的情况做好准备！\n\n所以我们从不在没有飞行员生存包的情况下离开机库。包上附有自动启动的信标，只要打开它，就会用无线电把我们的位置传回家。更不用说里面还塞满了其他有用的补给。\n\n如果你能找到那个不知落在哪里的背包，尽管立刻打开，里面的东西随便用。这仍然是在帮我的忙！'
WHERE `ID`=96559 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<你展开那张朴素的羊皮纸。>\n\n致我那些闹腾的赤脊山伙伴：\n\n这里的伐木工说，池塘里的鱼抢着咬钩，像是在比赛谁先吃到鱼饵。鱼不错，吃起来更好。等这场战争结束，我们几个朋友该来一场钓鱼比赛。\n\n规则很简单：站在池塘中央的小岛上钓鱼，直到太阳落到海加尔山最高的山峰后面。\n\n谁钓得最多，晚饭时就不用给鱼开膛破肚！\n\n——托宾'
WHERE `ID`=96561 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='这是真的吗？旅人回到海加尔山了！\n\n我简直不敢相信！也许有了你的帮助，我们终于能离开这个地方。东边残存的天灾军团不断袭击我们，许多人已成为他们腐化的受害者。\n\n求你了，$c，我想请你帮个忙。这里北边的山谷里长着一种开蓝花的草药，可以缓解感染带来的痛苦。请采一些带给我，让我能帮助伤者。'
WHERE `ID`=96616 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='朋友，树皮族对你的评价更好了，但你还有更多事要做。\n\n举起手来对付我们的敌人，尊重我们的传统。\n\n我们会仔细观察，到时候还有更多话要对你说。'
WHERE `ID`=96666 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='这看起来是山中工匠凯莱娜能用得上的东西。自从失去导师耶莉，她就很少来这里了。\n\n去北边山丘寻找她的工坊。阿克蒙德在大战中倒下后，她和导师搜集了她们自己能轻易带回的东西，把这些山麓上的许多机器都拆得干干净净。\n\n让这些残骸派上新用场，总比任由它们在这里生锈好。你的奔走能让曾被金属扼住的地方萌发新的生命。'
WHERE `ID`=96796 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听到高处有人类的尖叫时，我的斧头上还滴着恶魔的血。\n\n我抬头看见那个人被一只巨大的奇美拉抓在爪中。他猛烈反抗，野兽没能抓稳，把他摔了下来。\n\n从那样的高度摔下来，没有战士能活着离开。即使是敌人也应有尊严，所以我把他拖进阴凉处，让他安详离世。\n\n至于我，我一直在追寻先知们的预见——海加尔山的西北远处还有朋友留下。\n\n代我去寻找剩下的部落成员吧。荣誉要求我留在这里。'
WHERE `ID`=96830 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='甘……甘苏……洛克……甘苏罗克。这就是那只邪能奇美拉的名字。我以为我能……呃……独自在这里应付。根本不可能。它直接把我抓到了空中。\n\n我把匕首刺进了离我最近的一只眼睛，然后从比树梢还高的地方摔了下来。\n\n这次自不量力的不只是我一个。哈哈——啊……我不该笑的，已经够疼了。\n\n断骨还能治，可是……毒液……太邪恶了。\n\n把警告传出去，求你了！'
WHERE `ID`=96833 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='要对抗维罕·夺爪如今掌握的力量，我们确实需要强大的魔法。维利西亚夺走的法杖或许正是关键。\n\n我身为德鲁伊的力量已不如从前。为了阻止这种邪恶，我们需要山中神圣存在的帮助。\n\n回去找你在山上遇到的乌鸦。她很睿智，但荒野之灵向来善变，哪怕面对可怕的威胁也是如此。她也许不好应付，但我们需要她的帮助。'
WHERE `ID`=96930 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听着，走在泥地上的家伙。我当然以聪明机智闻名，但还有一位比我更威严、更强大的存在。\n\n我说的自然是荒野之神中最聪明、最狡黠、最美丽的杰雷曼！每只鸟都知道她的名字，她的智慧远比她的翼展更加广阔。她肯定知道那块老石头的魔法需要什么。\n\n她在你们这些走在泥地上的家伙称为宁静摇篮的地方筑巢。触摸旧桥上的乌鸦雕像，她就可能出现！'
WHERE `ID`=96931 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

COMMIT;
