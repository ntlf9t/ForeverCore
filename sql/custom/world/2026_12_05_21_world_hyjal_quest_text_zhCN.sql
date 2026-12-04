-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='衣柜里有一本账簿，记录着干草、木材、役畜和土地的交易。书页之间夹着其他一些私人笔记，尚未写完。\n\n账目本身讲述了一个故事：萨叶尔家族擅长将木材制成武器、工具、家具和货车。\n\n翻看书页，还能发现这个家族的其他亲人。阿比盖恩·萨叶尔也列在亲属之中。\n\n她一定会对这个很感兴趣。'
WHERE `ID`=97001 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我流着血被遗弃在这里——被丢在一旁，好让一支军队逃走。他们原本打算让我用生命为他们争取片刻时间。\n\n然而，我却被诅咒着活了下来，被迫看着永远燃烧的恶魔完成刀剑未能完成的事。这就是我的命运。\n\n但有些事情正在改变。部落和联盟重返这座被亵渎的山，战火再次躁动。\n\n我的怒火回应着它。\n\n如果你的怒火也是如此，就证明给我看。从这些亵渎猎犬身上给我带两把地狱猎犬尖刺来。\n\n痛苦会让我们的意志一致。'
WHERE `ID`=97009 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='刻有符文的碎片已经准备好了。从足够高的地方扔下，它们会在撞击时破碎，撕裂护甲和恶魔的血肉。\n\n有一座塔俯瞰这片荒地，它能让我们达到所需的高度。\n\n我们爬上去。我会留在阴影中，保护你的侧翼。\n\n到达塔顶时，你先投出第一枚，作为给我的信号。我会让毁灭降临到他们头上。'
WHERE `ID`=97010 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='除了照顾这里人们的精神需求，我也负责给他们准备吃的。我并没有真正学过厨艺，不过五年下来，也学会了一些料理食物的窍门！\n\n我相信大家都很想尝尝不同的东西。我记得，在我们聚集到山上之前，永望镇有个地精供应一盘盘小巧的美味雄鹿小汉堡……我真想再尝一个。山上也有很多雄鹿！你觉得能做一些吗？'
WHERE `ID`=97119 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='嘿，伙计，我正想把一些废品拆成机器零件，但东西变得太热了。\n\n我知道你在想什么：冬泉谷？变热？如你所见，我的破碎机和重新部署装置虽然在运转，却噼啪作响，很不顺畅！它们真正需要的是一种不会融化、滑落或烧掉的冷却材料。\n\n南边的山丘上游荡着一个讨厌的巨人，我们叫他雹怒。干掉雹怒，把长在他岩石躯体上的霜苔带给我。\n\n说不定对我有用！'
WHERE `ID`=97490 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='杰雷曼能活下来真是幸运。听起来她匆匆逃出了小屋，摆脱困境后一定欣喜不已。\n\n她会想和你说话的。去找到她吧。'
WHERE `ID`=99670 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'Hailspite','雹怒')
WHERE `ID`=97490 AND `locale`='zhCN' AND `LogDescription` LIKE '%Hailspite%';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`)
SELECT `entry`,'zhCN','雹怒' FROM `creature_template` WHERE `entry`=269213
ON DUPLICATE KEY UPDATE `Name`=IF(COALESCE(`creature_template_locale`.`Name`,'')='',VALUES(`Name`),`creature_template_locale`.`Name`);

COMMIT;
