-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='有了你带回来的额外物资，我手头的材料足够完成耶莉最初为这台投刃车设计的方案了。我修这东西已经修了……好吧，感觉像是修了一辈子！\n\n如果你能搭把手，整个工程就能快得多！我可以一步步教你，大部分困难的活儿应该都做完了……\n\n<凯莱娜交叉手指，祈求好运。>\n\n驱动系统和给它供能的能量电池已经快装好了。'
WHERE `ID`=92328 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='一只邪能奇美拉正在山间恐吓野兽和旅人。塞纳里奥议会称它为甘苏罗克。我来负责瞄准和发射投刃车。你去悬崖边的那面鼓那里，我们要把这个祸害彻底赶出山去。\n\n只有你把它的注意力引过来，我才有机会把它射下来。把野兽引到山脊之后，找地方躲好！\n\n没错，我保证带了满满一袋枫树种子！'
WHERE `ID`=92329 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你寻求的魔法既复杂又狂野，需要一种能够提供持续稳定能量的材料。我知道有一样东西正合适。\n\n阿克蒙德在这里得到了应有的下场时，他的许多爪牙也一同死去。他的首席副官阿兹加洛被杀了——而且正是被你这样的凡人杀死的！\n\n你能在这里的废墟中央找到阿兹加洛最后的遗骸。不必把所有灰烬都带给凯萨拉斯，一小撮就足够他用了。'
WHERE `ID`=92335 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='嘿！我正忙着想办法把这些残料变成能吃的东西。你愿意帮帮忙吗？这顿饭要是能多点花样就好了！菜单上有些不同的东西肯定不错。\n\n永望镇有个地精，手里有美味雄鹿小汉堡的食谱……正适合我这样的小手。如果你能做一些出来，那可太好了！山上的雄鹿身上就能取得鹿肉。'
WHERE `ID`=92433 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='往南的森林里有一头既庞大又狡猾的熊，我有时会去那里打猎。我们叫它挠头者，因为不止一个毫无防备的村民被它的爪子抓过。它埋伏在带着猎物回家的猎人附近，出其不意地袭击他们的头，把他们打晕，然后抢走猎物，逃回森林。\n\n它已经识破了我，知道我在追踪它。但它也许还不认识你的气味。\n\n拿着这具尸体把它引出来，杀了它，再把爪子带回来。'
WHERE `ID`=92446 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='自从我们从战争中逃出来，一直在努力保住安全。四面都是敌人，危险从未远离。\n\n我们东边的旧据点已经被亡灵占据。这些天灾军团的残余漫无目的地游荡，既可悲又危险。失去了指挥官的引导，它们不知所措……却依然致命。\n\n尽管我们尝试过，至今还是没能消灭它们。至少，有了你的帮助，我们可以把它们赶回去，暂时保住我们的安全。'
WHERE `ID`=92449 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='自从艾维娜圣殿年久失修，虫翅鹰身人就偷偷潜入，偷走了我们最后的德鲁伊圣物。其中一件叫地平线宝石，是一颗闪闪发亮的蓝色宝石，受到过羽翼女神本人的祝福。艾维娜的恩泽或许正有你完成任务所需的魔力。\n\n虫翅鹰身人肯定把它藏在某个巢穴里或附近。找到后，把它带给凯萨拉斯。'
WHERE `ID`=92500 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你知道我是个术士，对吧？现在虽然落魄到切肉糊口，但我曾经可是个强大的魔法师！\n\n我的小鬼老是自己跑开。虽然我可以把他召回来，但我有点好奇他在干什么。他一直偷偷跑去和这里东南方塔楼里一个被束缚的萨特说话。如果你不介意，我想知道他们在谈些什么。\n\n我相信没什么可担心的，但恶魔这种东西，谁又说得准呢？'
WHERE `ID`=92521 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我一辈子都在打铁，能感觉到一件武器何时偏离了它原本的用途。黑棘教徒打造的工具伤害土地，就像伤害血肉一样。杀死他们的教徒，把他们携带的东西带给我：一根法杖和一把仪式匕首。\n\n他们的刀刃不只是用来杀戮，他们有意用它们散播毒害。\n\n研究腐化留下的痕迹，我们就能了解他们的影响是如何蔓延的。也许，我们还能找到阻止甚至逆转它的方法。'
WHERE `ID`=92533 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们曾试图逃离这座山，但每次都被天灾军团阻挠。一个强大的巫妖会让我们消灭的敌人重新复生，再派它们来对付我们。只要那个巫妖还在，我们就永远无法安全。\n\n巫妖有一堆用来重新拼凑骷髅的骨头。拿着这支火炬，去废墟烧掉那堆骨头。巫妖一定会有所反应。\n\n把它的护符带给我，这样我们就能毁掉护符，彻底除掉它。'
WHERE `ID`=92591 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们想离开这座山，可天灾军团总是阻挠我们。一个强大的巫妖让我们消灭的敌人重新复生，再派它们来对付我们。就是那个巫妖让我们赢不了！\n\n巫妖有一堆用来重新拼凑骷髅的骨头。拿着火炬，去废墟烧掉那堆骨头。巫妖一定会有所反应。\n\n把它的护符带给我，我们会毁掉护符，彻底除掉它！'
WHERE `ID`=92592 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='嗯，你已经证明自己有本事处理这些琐事。现在我们可以看看，你是否值得信任，能够应对更大的威胁。\n\n在这里建立情报站只是工作的第一步。如果你想为接下来的行动打下基础，就小心进入达尔苟，也就是部落基地的遗址。\n\n找一处适合设立观察哨的高地，把附近的情况报告给我。到时候我们再向你详细说明任务。'
WHERE `ID`=92593 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogTitle`='恶魔之塔'
WHERE `ID`=92521 AND `locale`='zhCN' AND `LogTitle`='the-demon-tower';

COMMIT;
