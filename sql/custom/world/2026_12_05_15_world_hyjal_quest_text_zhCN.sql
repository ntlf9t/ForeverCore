-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='看来维罕成功窃取了一位荒野之神至少一部分的力量。这种事让我难以置信，但事实就摆在眼前。\n\n维罕说的“契约”又是什么？$n，你必须回到凯萨拉斯身边，告诉他你所了解的一切。\n\n很遗憾，以你的能力恐怕还远远不足以击败维罕这样的敌人。只有……也许只有荒野之神本身的力量才能抵消这种魔法。'
WHERE `ID`=93773 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你想向我们学习？海加尔山的树木会对我们说话。它们的树皮蕴含生命，上面长着我们称为月幕的苔藓。它柔软、翠绿，蕴含着山的灵魂。我们需要这种苔藓治疗伤痛，祝福树根。\n\n去吧，温柔的朋友。寻找薄雾萦绕、阳光隐没之处的古树。从树皮上取下月幕苔藓，带回来给我。有了它，我们就能治愈伤痛。'
WHERE `ID`=93825 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='死木族忘记了古老的传统。他们的爪子撕裂树木，心中燃烧着怒火。他们攻击我们，荒野为之震颤。\n\n熊怪的朋友，你能帮忙。去他们的巢穴，让他们知道荒野不会向贪婪低头。杀死那些污染树根的人，等他们的叫声不再回荡在树林中时回来。终结那些睿智却可悲的贤者吧，他们扭曲邪能，污染藤蔓。\n\n做到这些，我们会向灵魂诉说你的名字。'
WHERE `ID`=93826 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='山风带来黑暗的征兆。鹰身人在我们爪子到不了的高处筑巢。她们佩戴的宝石蕴含强大力量。将它们与我们的护符结合，就能保护我们免受诅咒，还能把灵魂系在我们的结界上。\n\n但攀爬很困难，鹰身人会用利爪和风暴攻击。如果你真像他们说的那样强大，就去狂风呼啸的高崖。鹰身人的领地在海加尔山中部的东北方，我们能看到她们在上空飞翔。从那些天空女巫身上取来护符，带给我。'
WHERE `ID`=93827 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='泉水旁的山风潮湿，草药在这浓重的湿气里晾不干。我们的同族从野外回来时，会把药包挂在树根之间通风良好的地方，散布在洞穴各处。\n\n现在去吧，找到挂在我们家周围的一串串干草药，带给我。我会用它们编制药包和护符，让我们的精神保持强健。'
WHERE `ID`=93828 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='死木族住在一个由海加尔山融雪汇成的池塘旁。那水纯净，蕴含着山的气息。我们用它调制饮品，也用它挽救濒死的树根。\n\n这里的泉水流得很慢。我们必须保护水源，小心使用。但他们的池塘充满生机，足以把我们的洞穴灌满两次。朋友，带一水袋那里的水给我吧。愿灵魂保佑你的脚步，让我们的洞穴畅饮大山的馈赠。'
WHERE `ID`=93830 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你闻起来像山风，强壮又自由！如果你的爪子没有忙别的，我有件事想请你帮忙。\n\n我们喜欢熊莓，它们圆圆的、红红的，霜降之后甜得像蜜。去树荫下找找吧。尖石和疯狂飞舞的东西太多，我们没法到最成熟的那丛灌木旁。\n\n给我带一大把来，我就做甜爪果酱！那是我最拿手的美食，我会分给你尝尝。\n\n说定了？'
WHERE `ID`=93831 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='高高的山坡上有石头翅膀。岩石野兽，半生半死。邪恶的手雕出了它们。别相信它们静止的姿态，那些眼睛在等待有人踏错一步。\n\n我们的幼崽不知道危险。爪子靠得太近，石头就会醒来，露出利爪和尖牙。\n\n去，把这些受诅咒的东西砸碎。折断它们的翅膀，碾碎它们的碎片，让山能够自由呼吸。'
WHERE `ID`=93832 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='海加尔山的猫头鹰不只有羽毛和飞翔。它们的利爪、羽翎，甚至骨头都低语着荒野的声音。我们用这些馈赠制作护符，束缚灵魂，保护我们的同族。\n\n但猫头鹰不会主动献出这些东西。你必须取走大山所提供的。杀死$1oa只猫头鹰，把尸体带给我。\n\n是的，我们请你把整个身体带回来，因为这样优雅的生灵所提供的一切，我们都不会浪费。'
WHERE `ID`=93833 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='掘地甲虫！它们真是祸害……现在它们在我们洞里挖的洞比自己的还多。看到它们偷偷爬过时，我们就挥舞棍棒把它们赶走，可它们跑得快，还会躲在黑暗里保护自己。\n\n爬上我们的洞穴时，如果你发现它们，就把它们踩扁！我们会用碎壳做一顿饭，所以也不全是坏事。'
WHERE `ID`=93834 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='凯萨拉斯为了对抗这一威胁而创造的魔法，对这场胜利至关重要。我们的德鲁伊应该能够复制这种魔法，大规模驱散为黑棘契约提供力量的结界。\n\n你应该回到凯萨拉斯身边，告诉他这里发生的事。请告诉他，海加尔守护者和塞纳里奥议会都感谢他。他应该知道，如果他想再次与德鲁伊同胞并肩作战，我们永远欢迎他加入。'
WHERE `ID`=93848 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='树皮族立足于脆弱的根基。死木族抓挠我们的土地，他们的腐朽日复一日地向深处蔓延。我们无法独自抵挡。\n\n死木巢穴的守卫是他们力量的中坚。如果你想得到我们的信任，就击倒那些污染树林的人。守护者倒下后，他们部族的其余成员也会变弱。这样我们就能扳平局势。\n\n为了平衡，击倒他们，帮助海加尔山保持完整。'
WHERE `ID`=93952 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogTitle`='击碎石之守望者'
WHERE `ID`=93832 AND `locale`='zhCN' AND `LogTitle`='shatter-the-stonewatchers';

COMMIT;
