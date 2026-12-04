-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='捡起这块生锈的金属时，你看到了另一个更光亮的工程零件。看来其他有用的东西都已被人搜刮一空。\n\n附近或许有人认得这个零件，或者知道谁会想回收它。'
WHERE `ID`=94479 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='现在有些人愿意和你说话，但不是所有人。要让更多族人像你所说的那样成为你的朋友，不能急于求成。\n\n留在我们身边，帮助我们的老人与幼崽，保护我们免受那些想伤害我们的人侵扰。\n\n当你能为我们带来更多帮助时，我们也会与你分享更多。'
WHERE `ID`=94504 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='术士们已经得到控制，我觉得这片区域尽在我们的羽翼之下了。\n\n<乌鸦满意地郑重点了点头。>\n\n虽然我们在这里的工作完成了，但其他地方还需要你的帮助。作为我的羽翼，我希望你去看看那边出了什么事。\n\n沿着路向西北走，前往古老的前哨。一位老朋友正在那里等你！'
WHERE `ID`=94782 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='逃出战争不代表我们在这里就安全了。东边那些怪物一直在祸害这片地方。\n\n也许你准备好迎接挑战了，嗯？\n\n干掉它们吧。反正没人会想念它们的。'
WHERE `ID`=95026 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='打猎和战斗总需要更多箭。制作箭羽时，我们用海加尔猫头鹰的白色羽毛。它们天生蓬松柔软，不过我会用特制的混合物让羽毛变硬，做成合适的箭羽。\n\n当然，你可以从猫头鹰身上取得羽毛，不过它们的巢里也会留下羽毛。这里南边到处都能找到它们的巢。\n\n带一捆羽毛回来，好吗？'
WHERE `ID`=95027 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='死木族的一位酋长深吼，在他们巢穴深处咆哮。他曾经不属于任何巢穴，在一个充满仇怨的夜晚，他受到了他们法术的蛊惑。\n\n现在，他喝下他们酸涩的树液，受诅咒的吼声更加强烈。\n\n去吧，终结他的恶行。拿走他的法杖，带到这里，让我知道他再也拿不到它。'
WHERE `ID`=95107 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们用远视看见了他们的巢穴。死木族在锅里熬制黑暗仪式的药剂，把这种污秽的混合物喂给幼崽，让邪恶的根扎下去。然后幼崽就学会用邪恶的方式战斗。\n\n去，阻止这种东西蔓延。杀死那些黑暗之徒，砸碎他们的炖锅。'
WHERE `ID`=95108 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='圣光抛弃了我。使命已尽，如今一切……都没了……\n\n光明化为黑暗只是时间问题。\n\n我曾以一种连我自己都不知道圣光能带来的凶猛，和恶魔及天灾军团作战……然而现在，我坐在这里和你说话，感觉……嗯，我说不清楚。有些人在失去之后能重新找到目标，可我却做不到……毕竟，我也只是我自己。\n\n现在，除非指挥官还有最后一次行动的号令，否则我只能等待接下来的一切。'
WHERE `ID`=95218 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你消灭了那么多天灾军团的爪牙，我们终于稍微安全了一些。我们很感激。\n\n还有一件事。我们知道山顶上有德鲁伊，他们守护着大树和井。\n\n他们为什么从来没有帮助我们？\n\n我们在这里待了五年！他们为什么连我们的消息都没送出去？告诉其他人，我们还在这里，还活着！'
WHERE `ID`=95248 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='现在我们知道死木族的存在不会直接污染水源，就可以带着这份样本，放心地施展结界了。我们听说他们的巢穴里有一池大山的泪水。\n\n做好战斗准备，前往死木巢穴深处，把这水倒入池中。\n\n了解黑暗深处隐藏的秘密后，再回到我们这里。'
WHERE `ID`=95273 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='好吧，走在泥地上的家伙，你可能已经注意到，松果和灌注邪能的黏液混在一起相当恶心。依我看，它也非常危险——这正是我们需要的！\n\n拿着这些松果，小心地——我再说一遍，小心地——前往附近的术士营地。到了之后，用这些东西把他们宝贝的工作台搅个天翻地覆。\n\n我相信亲眼看着结果会很有趣！这肯定能拖慢他们的进度。'
WHERE `ID`=95316 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='听着，$c。山上来了一些非常吵闹的访客。他们用邪恶的恶魔魔法污染土地，还在一堆堆灰烬上做实验。我们早该去调查了。\n\n我说的“我们”，指的是你。\n\n我要你到他们的营地四处查看，调查一番！看看能不能带回一些笔记，让我知道我们那些神秘的邪能“朋友”一直在干什么。他们那么自负，肯定写下过一些我们能利用的东西。也许他们身上就带着？'
WHERE `ID`=95317 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `LogTitle`='击败深吼',`LogDescription`=REPLACE(`LogDescription`,'Deeproar','深吼')
WHERE `ID`=95107 AND `locale`='zhCN' AND `LogTitle`='deeproar-down';
UPDATE `quest_template_locale` SET `LogTitle`='神秘药剂'
WHERE `ID`=95108 AND `locale`='zhCN' AND `LogTitle`='mystic-mix';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT `entry`,'zhCN','深吼酋长' FROM `creature_template` WHERE `entry`=259875
ON DUPLICATE KEY UPDATE `Name`=IF(COALESCE(`creature_template_locale`.`Name`,'')='',VALUES(`Name`),`creature_template_locale`.`Name`);

COMMIT;
