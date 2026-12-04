-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='$n，我能提供的帮助不多了。如果你打算长途跋涉上山，不妨去和那里的几位古老守护者谈谈。\n\n沿着道路向西走，朝北望向山脚。你最终会看到一处前哨，那是曾经巡视山坡的守护者留下的地方。那里有一位名叫梓木的古树，他和他的朋友们能够帮助你。'
WHERE `ID`=90487 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='有了你收集的全部材料，我就能将新的魔法注入你找回的法杖。现在，你应该可以用它来对抗维罕厚颜无耻地窃取的荒野之神的魔法。\n\n不过，我们得先试一试。把它带给永恒之巅一位名叫蒂亚拉·白鬃的德鲁伊，她或许能帮上忙。'
WHERE `ID`=90647 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='<某个人或某种东西翻动了泥土，留下四散的碎骨。一个形状古怪的凹痕延伸进冰冷潮湿的泥土深处。\n\n附近可能有什么东西造成了这番扰动。>'
WHERE `ID`=90702 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='战斗往往漫长而艰苦，率领战斗的人愿意挺身对抗迫在眉睫的威胁，直面死亡。\n\n事实上，作出牺牲的人不只在战场上。我们常常忽视那些尽自己一份力的人。\n\n那边就有一个工人，他叫……仔细想想，我竟然连他的名字都不知道。我这算什么人啊？我们待在这里的这段时间，一直是他照顾我们，让我们衣食无忧。\n\n你能跟他说说话吗？告诉他，工作已经完成了。'
WHERE `ID`=90750 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='在野外生活了五年，我们的物资都快耗尽了。这地方可全是我们白手起家建起来的！我们正好需要你这位制皮匠的手艺。\n\n我得修补一些帐篷和建筑，还要补好一些护甲。你给我带两片毛皮护甲片和一块熟化毛皮来，我就帮你把它们做成特别的东西。'
WHERE `ID`=90854 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='往北不远就是昔日战场的遗迹。那里仍有少量天灾军团的残余。\n\n那些没有心智的亡灵本身就是威胁，而守望者又时刻警惕地盯着进入这片区域的人，让清除天灾军团的威胁变得更加困难。\n\n夺走这些守望者最珍视的东西，消除这个威胁。'
WHERE `ID`=90865 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='我们被困在这里五年了，所有东西都得从头造起！你知道为了做点工程学的活儿，我得想出多少临时办法吗？\n\n嘿，只要你帮我弄来一些材料，我保证不会让你白忙！给我做几个秘银外壳和一个机械修理包，让我能修好一些东西，我就把自己琢磨出来的几样本事教给你。'
WHERE `ID`=91564 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='那些亡灵把我们困在这里这么多年，而你成功杀出了一条路。我们永远也无法报答你的恩情。\n\n我代表大家，还有一件事想请你帮忙。我们知道山顶有德鲁伊，他们守护着诺达希尔和永恒之井。\n\n为什么他们从来没有来帮我们逃出去？\n\n我们被困了五年，如今终于看到一线希望……可是，德鲁伊为什么没有来找我们？\n\n请告诉他们，我们还活着！'
WHERE `ID`=91688 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='死木袭击了我的幼崽和他的父亲。他坚守阵地，为保护我们战斗到死。我们必须回家，但前路黑暗，满是利齿。\n\n跟紧我们，好好保护我们。我来带路，你来抵挡敌人，我们就能平安回到洞穴。'
WHERE `ID`=91696 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='感谢你帮忙采集熊莓。信任是一步步建立起来的！你身上有了浆果树脂的香味，长者们应该会更愿意接纳你。\n\n去和迷雾之爪长者、松语者长者谈谈吧。'
WHERE `ID`=91697 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='<一位熊怪女族长隔着笼子向你说话。>\n\n“死木把我和幼崽关在结实的笼子里。钥匙挂在死木守卫的腰带上。你去猎杀他们，拿走钥匙，打开门闩，放我们出去。做到这些，树皮族就会知道你真心待我们。”'
WHERE `ID`=91698 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `QuestDescription`='我已经好几年没见过像你这样的|5$r了！\n\n噢，我不知道该怎么办！我的朋友梓木病了，可我不能丢下他不管！\n\n你能从这里东南方未受污染的土地上帮我取些未受污染的土壤吗？我可以用它做些药敷，或许能让他好受一些。'
WHERE `ID`=91754 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

COMMIT;
