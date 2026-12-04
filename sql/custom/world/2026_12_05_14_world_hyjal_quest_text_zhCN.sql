-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='荒野之王通过比海加尔山本身更加古老的阴影窃听消息。随着部落和联盟重新深入这片神圣的土地，他的斥候现在行动得更加积极。黑棘契约感受到了我们抵抗带来的压力，一天比一天疯狂。\n\n追捕黑棘信使，在她把重要情报带回主人身边之前截断她的行程。\n\n她在营地之间往返。观察她的路线，击倒她，把她携带的东西带回来。'
WHERE `ID`=93422 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='海加尔山最凶猛的邪能奇美拉名叫甘苏罗克。它喜欢俯冲下来，捕食离开巢穴的野兽。不仅如此，它还让角鹰兽进出海加尔山变得比平时更加危险！\n\n先去猎杀一只躲在山顶阴影中的夜刃豹。然后在北侧山脊奇美拉进食的地方，放下一些猎豹的肉。\n\n把甘苏罗克引过去，杀死它，再带着它的心脏回来。玛恩会研究心脏，以帮助治愈海加尔山。'
WHERE `ID`=93444 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='站在海加尔山是一件沉重的事，许多战友在这里横遭厄运。连这片土地都回荡着悲伤：布满灰烬的陨坑，还有痛苦得无法忘却的记忆。\n\n但你带来了东部王国的一丝火光，一股抵抗这片阴霾的暖意！我的儿时好友托宾和我一起参了军。尽管我还抱有希望，却也担心他的灵魂会遭遇什么。\n\n小时候，我们常在赤脊山的止水湖上打水漂，消磨整个下午。去找找岸边的船锚，纪念一下我们的消遣，好吗？'
WHERE `ID`=93510 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='维罕的研究笔记记载了他如何追随领袖荒野之王的野心，试图窃取荒野之神的力量。他成功的次数很少，结果也并不如意。如果他是一位更强大的德鲁伊，恐怕早就迅速吞噬杰雷曼的精华，获得更强的力量了。\n\n山顶营地的海加尔守护者一定想知道这件事。'
WHERE `ID`=93521 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们在这里时刻受到黑棘契约和海加尔山敌对生物的威胁。但我们可以利用荆棘！只要借助一点自然之力，就能种出新的荆棘丛，帮助保护我们的营地。\n\n在路边种下荆棘种子，在旅店、储物塔以及道路附近的树林旁构筑屏障。'
WHERE `ID`=93547 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='为了一个迷失灵魂即将消逝的愿望，你特意跑了那么远的路——谢谢你，$n。在湖边看到另一个灵魂，想起两个朋友比赛谁能扔得更远的往事，就足以把我带到这一刻。灵体依附于和活人之间最牢固的羁绊。\n\n我们从没能把石头从湖的一边打到另一边……\n\n<幽灵凝视着湖面。>\n\n我想起来了。来悲泣之眠见我吧——那是我们最后一战的地方，就在悬崖上那座毁坏的塔附近，破损的火炮旁。'
WHERE `ID`=93551 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='东南边这处山崖……那座塔的残骸。他们凄厉的惨叫深深刻在我脑海里，永远在记忆中回响。\n\n让我卸下心中的重担，向你讲述我的失败吧。'
WHERE `ID`=93567 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='永恒之井周围的土地上到处都是荒野之王的追随者。他们之中许多人曾与我们并肩作战，受同样的誓言约束，但他们的忠诚已经变成了不计后果的狂热。他们不断阻碍我们照料诺达希尔、保护永恒之井。\n\n我不会假装这件事很容易，也不会假装自己能不沾鲜血。但我们不能任由他们伤害我们的土地，或在更大规模的进攻开始时袭击我们的侧翼。\n\n迅速削减他们的人数吧。愿艾露恩宽恕我们因形势所迫而做的事。'
WHERE `ID`=93584 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='噢，一块美味的小点心……\n\n别怕，我开玩笑的。不过，我确实能像折断枯枝一样拧断你的脊梁。毕竟，我可是荒野的半神。\n\n如果你想得到我的好感，又不想成为我的食物，也许我可以给你派个任务？\n\n我的一窝幼崽跑出去玩了。这山上没多少东西能直接威胁它们，但山顶附近有黑暗的事物在活动，我不想心存侥幸。\n\n你愿意去看看它们吗？当然，作为交换，我就不吃你了。'
WHERE `ID`=93615 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='荒野之神的等级秩序被扭曲了。如今，一切都在变动，世界的本性像黏土一样可以塑造！\n\n我的同类再也不必忍受捕食者的獠牙，因为现在，我们要捕食所有曾经吞食我们的家伙！\n\n颤抖吧，脆弱的生物，你既没有力量，也没有速度阻止我们！'
WHERE `ID`=93617 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='旧战争机械的残骸正在腐朽生锈，但我们可以加快大自然收回它们的速度。\n\n拿着这袋你之前收集的种子。我给它们施了一点魔法，帮助它们更快生长。把种子放在旧战争机器附近，让植物长出来，覆盖那些残骸。战争的记忆将渐渐成为过去，大自然也会重新占据自己的空间。'
WHERE `ID`=93747 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你做得很好，帮了我和这座山的大忙。\n\n我正准备炖点东西，如果你愿意帮我收集一些食材，我很乐意与你分享。\n\n虽然我不愿杀害任何野生动物，但生命的循环需要养分。均衡搭配食材对我们有益。取几块海加尔雄鹿的鹿肉，再配上附近绿地中生长的猩红块茎植物那富含淀粉的根，正合适。'
WHERE `ID`=93759 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'Ve''han','维罕')
WHERE `ID`=93521 AND `locale`='zhCN' AND `LogDescription` LIKE '%Ve''han%';

COMMIT;
