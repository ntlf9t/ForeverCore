-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='我相信我的一位好朋友或许知道，怎样为凯萨拉斯的计划提供额外的力量来源。\n\n他当然是我的密友，一定会非常高兴地帮助像你这样奉我之命行事的人！\n\n你可以在这里南边那个到处都是亡灵的地方找到那只老臭羽毛。我想你们凡人叫那里悲泣之眠？\n\n一定要提到是我派你去的！他一定会非常喜欢……那是当然！'
WHERE `ID`=96939 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听着，凡人。这工作看起来或许不光彩，但受到我庇护的生灵帮助维系着自然的平衡。我们将许多重要的养分送回土壤，让新的生命得以诞生。\n\n这些亡灵破坏了这里的循环，赶走了在我羽翼下寻求庇护的生灵。当你在外面发挥你那小小杀戮生物的本性时，能不能帮我收集一些骨头？\n\n我想为我的孩子和追随者重建巢穴，这样枯萎结束后，我们就能享用一顿大餐。'
WHERE `ID`=96957 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='战争。\n\n等我响应氏族的召唤赶到时，战斗已经结束，回应我刀刃的只有灰烬。\n\n我的目标重新铸就了。\n\n这座山记得力量——古老的力量乘着山风，存在于山水之中。我愿赢得资格，沿着山脊前进，抵达通往山顶的路上那座陷落的要塞。\n\n恶魔亵渎这些坟墓。在与你并肩作战之前，我必须知道你有足够的能力。点燃两堆篝火，然后回来找我。火焰会引出我们的敌人。'
WHERE `ID`=96959 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='如果那位隐士真想让他的小计划离巢飞翔，恐怕就需要一种强大的能量来源，一种能持续存在而不崩溃的力量。\n\n<杰雷曼望向天空，一边思考一边轻叩鸟喙。>\n\n啊，对了。我知道可以去请教哪个聪明的家伙。向北进入你们凡人称为达尔苟的地方，就是有恶魔的那一片，寻找狐狸荒野之神雷纳拉德。我相信他能解开我们的小难题。'
WHERE `ID`=96964 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='说起来，你在我的领地里四处蹦跶的时候，介意帮我个忙吗？\n\n战争胜利后，许多军队起身离开。不知出于什么原因，他们觉得有些补给不值得带走。也可能他们都死了，谁说得准呢？\n\n无论如何，这些补给对我和我的幼崽有用。不幸的是，它们往往也在恶魔出没的地方。带上这撮毛，在拿取工具时对恶魔使用它，好分散他们的注意力。'
WHERE `ID`=96971 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='自从那些讨厌的黑棘德鲁伊掌权以来，海加尔山上许多力量较弱的神灵……嗯，直说吧，他们试图颠覆自然秩序。\n\n其中最过分的就是卡拉斯。\n\n<杰雷曼翻了个白眼。>\n\n那头傻鹿似乎又把自己和她的鹿群当成捕食者了。\n\n别误会，一开始这确实很有趣，但现在是时候让一切回到我们的羽翼之下了。\n\n请去和她谈谈，看看你能不能让她恢复理智。'
WHERE `ID`=96978 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你有能力，动作迅速，也毫无畏惧。火焰会把恶魔从藏身处引出来，他们的军阀也会跟着出现。他们会来寻求统治，迎接他们的却是复仇。这一刻，山的意志将通过我们发声。\n\n来，让我们杀出一条穿过这些地狱爪牙的道路，终结他们的统治。我的刀刃渴望斩破他们的阵列。'
WHERE `ID`=96983 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='正如你所说，从这里开始山路越来越陡。疲惫的双腿连空背包都觉得沉重。旅人，我还想请你帮个忙。把我多余的装备带到前面的山顶，交给玛恩·尤霍恩。他正在诺达希尔附近帮助重建立足之地。\n\n等我在这里完成仪式后，会按自己的步调跟上。到达时，我会从他那里取回装备，并协助他们的工作。这样，我们既能尊重旅程，也能珍视大山的馈赠。'
WHERE `ID`=96991 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你知道，他们带来的工具足够开始基本工作，但固定用的材料永远不够。我的手可受不了一直绕绳子。\n\n善于随机应变比事先准备还重要。\n\n带一个空袋子，到这里西南方宁静摇篮周围那些烧毁的联盟建筑残骸里去。把灰烬里能找到的钉子和支架尽可能多地装进袋子。'
WHERE `ID`=96992 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='这具仍然紧握投矛的骷髅身上，有着巨魔猎头者的明显特征。\n\n它一只白骨手掌中握着一块皮裹布，上面饰有巨魔文字和暗矛部族颜色的面部颜料痕迹。这一定是用来涂抹战漆的化妆包。\n\n暗矛部族的成员或许认得这些神圣兽皮上的文字。'
WHERE `ID`=96998 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='戴着这东西的人是为了心中的信念而战。森金村是个小村子……那里的人血脉相连，亲缘深厚。\n\n家乡一定有人在思念这块裹布，还有带着它的战士。\n\n你去回音群岛的时候，把裹布带上，送回森金村。他们会知道它属于谁，也会为你送它回家而敬重你。'
WHERE `ID`=96999 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='在这……第二次生命之前，我在父亲的店里学会辨认木材的纹理。\n\n战争来到海加尔山时，他留在了那里，为前往山顶的人制作武器。我逃到了洛丹伦。他最后一封信来自山上的营地，此后再无音讯。\n\n我的死亡大概并不比他温和。当我在幽暗城苏醒时，感觉已经过去了很多年——其实还不到两年。\n\n你看起来有能力攀上那座山。无论你找到我父亲劳伦斯·萨叶尔留下的什么东西，都能给我带来安慰。'
WHERE `ID`=97000 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'Lawrence','劳伦斯')
WHERE `ID`=97000 AND `locale`='zhCN' AND `LogDescription` LIKE '%Lawrence%';

COMMIT;
