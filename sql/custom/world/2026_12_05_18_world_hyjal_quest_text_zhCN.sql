-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='谢谢你的帮助，$n。我一位亲爱的朋友正在山顶等你。\n\n沿着东边的路往上走，就能找到她。'
WHERE `ID`=96025 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你一定见过那个老顽固吧？他就住在这里南边的洞穴里。\n\n你必须把这根法杖和我的羽毛一起带给他。他会明白这是什么意思。或者不会！无论如何，都能引起他的注意。\n\n他或许是块老石头，但他很可靠。在这么重大的事情上，他是为数不多我愿意信任的凡人之一。\n\n快去，走在泥地上的家伙！我担心一片我们看不见的阴影正在笼罩海加尔山。'
WHERE `ID`=96131 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='旅人，小心！虽然艾维娜圣殿就在前方，但这片区域如今被虫翅部族的鹰身人占据了。\n\n和我的家族高羽族一样，我是艾维娜的追随者，但虫翅族可没那么忠诚。她们对所有经过自己领地的人都是威胁。\n\n如果你能穿过她们的地盘，我的表亲菲比·高羽就在前面帮助守护圣殿。'
WHERE `ID`=96145 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='$C，我想请你帮个忙。这件事对我意义重大。\n\n虫翅族伏击并杀害我的姐妹后，夺走了她们的珠宝，把这些珍宝当作战利品。更糟的是，她们把我们的珍宝和未孵化的幼崽一起藏在巢里，这更加证明了她们的堕落。\n\n请帮我收集逝去姐妹们的珍宝。如果可以，尽量别伤害那些尚未孵化的蛋。不过，敌人的蛋碎了，我也不会因此睡不着觉。'
WHERE `ID`=96252 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<某种东西在骨堆里不祥地蠕动，绿色的软泥从新添上的骨头下面渗了出来。>'
WHERE `ID`=96255 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我从刚孵化时起就熟悉这些山丘。如果说有什么事是我知道的，那就是松果能解决很多问题。\n\n大概出乎你的意料吧？\n\n<乌鸦向你眨眨眼，露出一副密谋的神情。>\n\n去帮我取一些，这是我正在酝酿的小计划的一部分。我保证不会让你白费力气。\n\n附近任何健康或活着的树下面应该都能找到。不过要避开那些受腐化的树，那些松果没有用！'
WHERE `ID`=96262 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<你刚靠近那个不断搏动的瘤结，它就从树上掉了下来，露出渗出的绿色树液。看来树皮里的腐化已经深入树木内部，但这棵树还没有死。\n\n环顾四周，可以看出腐化已蔓延到附近的一些树木，但它们遭受腐化的程度并不相同。\n\n或许现在拯救附近受感染的树木还不算太晚。\n\n如果你尽可能多地清除找到的腐化瘤结，高羽族一定会感激你。>'
WHERE `ID`=96296 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='带着奇美拉甘苏罗克那充满剧毒的心脏，浸入永恒之井的古老井水中。\n\n仔细观察井水如何对腐化作出反应，观察自然如何铭记那些遭到系统性腐化破坏的事物。\n\n把这个器官带回来，我们一起解读它呈现的迹象，了解平衡是否还能恢复……还是说，创伤已经太深。'
WHERE `ID`=96301 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='$n，大战期间被召唤到海加尔山的先祖之灵并没有全部消逝。大牺牲之后，有些灵魂受到诺达希尔的吸引，至今仍徘徊在那里。这些小精灵停留在悬于井上的根须之间，困在今世与彼世之间的炼狱中。\n\n用这根附魔的树枝为小精灵带去安宁，让它们的记忆与永恒相融。\n\n你不必亲自释放所有小精灵。找回五个小精灵的意志，然后把树枝还给我们。'
WHERE `ID`=96303 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我……没有多少时间了，凡人。你必须带走这根法杖，它是世界之树的一根树枝……被腐化了……不对劲。我把它带到了这里……\n\n荒野之神……他们必须知道。把它交给她。那只……乌鸦……\n\n<垂死的荒野之神不再动弹，双眼茫然地望着前方。他所剩无几的实体似乎正在崩解、飘散。地上有一根微微发光的树枝，顶端嵌着一块病态绿色的水晶。>'
WHERE `ID`=96321 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你知道吗，作为一个凡人，你如此轻易就服从命令，真让我刮目相看。\n\n你就那样走进去，眼睛都不眨一下就杀了那么多人！\n\n啊……但现在轮到你履行交易了，“朋友”。我帮你拆散了愚蠢的灰烬统治，除掉他们的首领，重创了他们在这里的行动。\n\n我想我已经赢得了自由。\n\n<弗尔克的眼中闪烁着期待。>'
WHERE `ID`=96322 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<弗尔克看着灰烬统治首领们血淋淋的骨头，得意地咯咯笑起来。>\n\n噢，这真是太完美了！\n\n<弗尔克在笼子里来回蹦跳，一直窃笑着。>\n\n现在该让那些术士得到应有的下场了。沿着路走，这里西边有一大堆骨头。相信我，你绝不可能错过。那里是他们所有“失败”实验的归宿。\n\n我就想把这些蠢货的遗骸扔在那里，让全世界都知道他们有多失败！'
WHERE `ID`=96435 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

COMMIT;
