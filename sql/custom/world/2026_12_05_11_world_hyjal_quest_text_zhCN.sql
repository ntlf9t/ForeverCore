-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='山顶的飞行生物仍能从最高处的气流中呼吸，那里尚未被腐化完全侵占。角鹰兽的羽毛和奇美拉的毛发飘荡在这些风中，吸收了空气中对未受污染的土地的记忆。我需要这些残留之物作为媒介，增强净化熏香的力量。\n\n替我收集它们吧，这样我就能在仪式开始前，把风所知晓的东西凝聚成净化的烟雾。'
WHERE `ID`=92017 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们换个办法试试。看到上面那根树枝了吗？对！就是那根。我需要你帮我把它弄断。其他地方还缠着不少绳子，所以应该不至于出大事……希望如此。\n\n你能退到安全的地方，朝那根树枝挥上几下吗？\n\n<芬维克指了指头顶的某个东西。>\n\n请小心点！'
WHERE `ID`=92064 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我和兄弟芬维克最近成功进行了一次火箭试验，唯一的问题是，他还没回来！他的降落伞打开后，我看着他飘向南方，后来就看不见了。\n\n看来他可能落在海加尔山了！\n\n如果你能帮他离开降落的地方，我相信他会想办法报答你的。能让我的兄弟回来，我就感激不尽了！'
WHERE `ID`=92094 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='<一个灵魂出现在你面前，刚刚打完一个大大的哈欠。>\n\n你身边没有战友……穿得也不像个士兵。我们当时击退了阿克蒙德？\n\n过去太久了，我几乎忘了自己曾经是谁。但你……你一定是多年来最早踏足这些陨坑的人之一。\n\n<老兵环顾四周。>\n\n我们去这里西边的观景处继续谈吧，那里的景色我还记得很清楚。很久以前，我把剑鞘留在了那里。'
WHERE `ID`=92100 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='海加尔山令人难以承受。噩梦和杀戮的记忆仍在这些陨坑间萦绕。\n\n但你的身上带着卡利姆多的温暖！我的朋友托宾也参了军，和我一起作战，但我担心他的灵魂遭遇了最坏的结局。\n\n联盟的连队给了我们坐骑，让我们在即将出征前驯服它们，和它们培养感情。我们骑着马在贫瘠之地兜风，还把名字刻在了千针石林大升降梯的底部。\n\n去看看那些刻痕还在不在，好吗？这能让一个疲惫的灵魂得到安慰。'
WHERE `ID`=92101 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='为了一个迷失灵魂即将消逝的愿望，特意跑那么远的路——谢谢你，$n。你站在那里思索那些刻痕，再加上你目前所知的零碎往事，就足以将我带到这里。如今，我的存在与我同活人之间最牢固的羁绊相连。\n\n我比托宾先到达盐沼，但他在赛道上远远胜过了我。\n\n我现在记得更清楚了。来悲泣之眠见我吧——那是我们最后一战的地方，就在悬崖上那座毁坏的塔附近，破损的火炮旁。'
WHERE `ID`=92102 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我看得出你在努力，这比大多数人做得都多。只要你也以善意待我们，我们会慢慢对你敞开心怀。\n\n进我们的洞穴，去和欧西谈谈。她愿意接纳别人，会给你更多帮忙的机会。'
WHERE `ID`=92111 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我是仅存的高羽族人之一，也是艾维娜真正的追随者。我们尊重并敬仰天空主母，也将利爪德鲁伊视作盟友。\n\n虫翅鹰身人占据了高原的大部分地区。她们不承认我们的守护者艾维娜，只想掠夺周围的土地。\n\n鲜血已经流下，必须让她们偿还。让她们的羽毛随风飘散吧。'
WHERE `ID`=92147 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='黑棘契约。他们就是这么称呼自己的。那些背弃信仰的德鲁伊占据了海加尔山顶，行事暴力而极端。他们认为玛法里奥·怒风夺走了他们的不朽，并发誓要夺回被迫放弃的力量。此前我不明白赋予他们力量的魔法是什么，但现在渐渐清楚了。\n\n拿着法杖，对山上的黑棘德鲁伊使用。它应该能感应并驱散保护他们的结界。'
WHERE `ID`=92169 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='要打败维罕，我们需要一丝天空的力量，一点神圣的恩泽，如同仰望天空的人渴望飞翔。\n\n前往艾维娜圣殿，寻找天空领主欧穆隆。作为利爪德鲁伊的领袖，他能帮忙为我们带来一丝艾维娜的恩泽。'
WHERE `ID`=92171 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='唉，战争结束后，我们只能靠搜罗来的东西从头建起这个村子。连番战斗让我们的武器磨损严重，更别提我们还需要工具了！\n\n我一眼就能认出同行。你能抽出时间和材料，帮我做些致密磨刀石和致密砂轮吗？我们真的很需要它们！'
WHERE `ID`=92189 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='这么说，那位隐居的德鲁伊想找一种力量来平衡他那魔法中的“生命”？那么答案自然是死亡。为此你算是找对地方了。\n\n你肯定已经看见我的领地里到处都是亡灵。驱使它们死后仍能活动的，正是窃取来的力量。\n\n你说的法术恰好需要这种被窃取的力量。杀死亡灵，在它们的颅骨中寻找凝聚成形的被窃取的生命。找到后，把它交给凯萨拉斯。'
WHERE `ID`=92317 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogTitle`='火箭侏儒',`LogDescription`=REPLACE(`LogDescription`,'Fenwick','芬维克')
WHERE `ID`=92094 AND `locale`='zhCN' AND `LogTitle`='rocket-gnomes';
UPDATE `quest_template_locale` SET `LogTitle`='重返锻造'
WHERE `ID`=92189 AND `locale`='zhCN' AND `LogTitle`='back-to-the-grind';

COMMIT;
