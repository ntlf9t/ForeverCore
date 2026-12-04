-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='要真正破坏这里的行动，把我从笼子里放出来，我们就得杀掉四个非常强大的凡人。笼子上有恶魔结界，他们四个全都死了，结界才会消失；结界消失之前，那把钥匙也用不了。\n\n听着，你看起来是个能照顾好自己的|5$r，但在我告诉你有用的情报之前，还得让我更确信你真的能对付这些愚蠢的术士。\n\n比如，先杀掉一大堆术士。简单吧？'
WHERE `ID`=95318 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听着，我知道你能闻到我身后的邪血池，也肯定见过从池子里长出来的水晶。阿克蒙德的灰烬飘落在山坡这一侧，使这些水晶具有特殊的性质。\n\n它们的形成方式让它们特别善于吸取邪能，这对我这样的人来说可是个大问题，不过它们仍有用处。\n\n我要你帮我收集一些。尽量多找几种，等我看到了就知道需要哪一种。'
WHERE `ID`=95319 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='顺着路往上，在恶魔施法者营地的入口附近，有个被关在笼子里的恶魔一直在大吵大闹。\n\n他嚷嚷个不停，说什么囚禁和自由，好像还提到了烧焦的骨头和复仇？\n\n<乌鸦凑近，露出一副淘气的神情。仿佛为了强调什么，她随后用一只爪子晃了晃一把铁钥匙。>\n\n看看我们能不能和这位小“朋友”做笔交易，弄清他对那些讨厌的恶魔施法者知道些什么。'
WHERE `ID`=95320 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='是时候砍掉这条多头蛇的脑袋了，你明白我的意思吧。\n\n要拖慢这里的行动，就得杀掉三名首领。正好，杀了他们也是解除我笼子上结界所必需的。\n\n泰娅哈在那棵阴森的树旁边的疾病之屋。达兹卡在放满药剂的炼金区，而那个蠢货弗兹莉毫无疑问就在营地北侧山脊的软泥池旁。\n\n去杀了他们，把他们的骨头带给我！'
WHERE `ID`=95378 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='容器大师布拉沙恩·冥暗。\n\n<弗尔克龇牙怒吼。>\n\n就是他在山顶制服了我。我会落到这里，全是因为他。\n\n他对邪灰水晶的研究是这次行动的支柱。他一直痴迷于尝试将灵魂锚定在水晶里，那些令人厌恶的黑棘家伙也注意到了他的研究。\n\n用这块完好的水晶吸取他的力量，然后杀了他，把他的灵魂石带给我。'
WHERE `ID`=95379 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听好了，$c。看来我们遇到了相当棘手的状况。我知道那些该死的恶魔施法者没干好事，但事情比我预想的还要糟得多。\n\n好在我有个主意！\n\n要让它奏效，我需要周围软泥生物身上的邪能软泥。它们就在我身后的邪血池里。不要骨头，也不要碎块，只要软泥！碰过之后记得擦干净手，它似乎有腐蚀性。\n\n别担心，我相信你总能想办法把它带给我。'
WHERE `ID`=95380 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='陌生人，你在变化的时刻来到了海加尔山。\n\n你或许已经看到，旧日战争在这片土地上留下伤痕，邪能也污染了这里。要让海加尔山存活，自然必须重新繁盛。\n\n如果你愿意帮我从一些未受污染的植物上收集种子，我会很感激。这里东边的荒野中长着许多花，寻找小小的红花或黄花吧。'
WHERE `ID`=95568 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='猫头鹰受到山坡上邪能腐化的威胁，也受到被邪能毒害、激怒的生物的威胁。许多猫头鹰舍弃了巢穴，飞到山上更安全的高处。另一些则在保护幼崽时死去了。\n\n要让猫头鹰拥有未来，就必须保护鸟蛋，养育雏鸟。把被遗弃的蛋带给我。你可以在这里北边和东边的树根旁找到被遗弃的巢穴，里面可能有蛋。'
WHERE `ID`=95569 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='新生的循环终于开始了。古树们……将再次崛起，自然世界的力量也会循着自己的道路……绽放。\n\n你……帮助我们让天平向自然的一侧倾斜。也许……我们还能在更严峻的形势下……发挥更大的作用。\n\n向西走……那里连土地都呈灰烬的颜色……你或许能找到一位能帮忙的存在。她看起来可能只是一只小鸟……但她的力量很强大。'
WHERE `ID`=95766 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='像我们这样过着艰苦的生活，每天都是挑战！工具、衣服，生活中的一切都在磨损。好在这磨不掉我们的精神！\n\n衣服和毯子破旧不堪，实在让我们发愁。你会裁缝，对吧？那你能不能给我带几卷符文布，我好补上几个洞？'
WHERE `ID`=95769 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='啊，一位$c。我在你身上看到了强大的力量和决心——要将邪恶驱逐出这片土地，就需要这些品质。\n\n大战时在这片土地上行走的恶魔虽然被击败了，但仍有一些残留。阻止它们逃脱非常重要。\n\n东边的废墟很危险。带着你的力量进入它们的巢穴，在我们的土地毁灭之前，消灭这些不受欢迎的家伙。'
WHERE `ID`=95793 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='正如我们猜测的那样，容器融合成了新的东西——强大的东西。\n\n既然容器能捕获并储存能量，我想一定有办法利用这种力量。邪能神器很少安全，也不容易弄到，不过我们不妨用它做点什么，嗯？\n\n该进行实地测试了。\n\n拿着水晶，对付贝萨泽尔和玛佐戈尔——他们最强大的两个恶魔。光是他们的存在就足以让营地得到严密保护。看看我们能否改变这一点。'
WHERE `ID`=96003 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

COMMIT;
