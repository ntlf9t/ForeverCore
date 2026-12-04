-- Community translations for the restored quest chains.
-- Keep any existing quest text rather than replacing another translation.
START TRANSACTION;

UPDATE `quest_template_locale`
SET `QuestDescription`='是的，托马斯·贝利。\n\n<戴索尔的神情突然变了，似乎想起了有关这个人的美好回忆。>\n\n天灾军团围攻我们的前哨站时，托马斯是第一批牺牲的人之一。直到战斗结束后，我才听说他的死讯。真令人惋惜……他是个很有前途的年轻人。\n\n我想，我们应该把这枚戒指送给他心爱的米歇尔。如果我没记错，他常常提起闪金镇。'
WHERE `ID`=96077 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `QuestDescription`='你的帮助对我们的侦察行动至关重要。把这份情报带给暴风城的马迪亚斯·肖尔大师。\n\n记住，不能向任何人提起我们在这里的活动、我的存在，或是军情七处参与此事。我还有许多准备工作要做，也得确保计划按部就班地进行。\n\n我们会再联系你的。'
WHERE `ID`=96529 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `QuestDescription`='好了，情报员，你升职了。\n\n把这些最新命令带给约翰，他在海加尔山的营地里。这里还有一些额外装备，他在山顶的行动中会用到。\n\n你的协助对我们在卡利姆多的整体战略至关重要，$n。不要耽搁。\n\n你可以走了。'
WHERE `ID`=96676 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `QuestDescription`='我已经在原来的那一页上、我的名字旁边写了说明并签了字。\n\n把账本交给幽暗城人口登记处的皇家管理人巴哈乌斯，向他说明它是在哪里找到的。他必须知道我一直待在店里，账本却是如何送到我手里的。\n\n你可以如实告诉他：阿比盖恩·萨叶尔又向一个陌生人讲了她那段伤心往事，而你恰好有办法帮她追查下去。\n\n再次感谢你为我的家人做的这一切。'
WHERE `ID`=97006 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `QuestDescription`='我已在相关页面上盖章，供阿比盖恩留存，也更新了我们自己的记录。\n\n当阿比盖恩打算把任何财产运入被遗忘者的领地时，她必须再向皇家人口登记处提交后续报告。\n\n你可以把账本还给她，并提醒她：她对军事区军需处的合约义务尚未履行完毕。因此，在试图行使这些战前财产所有权之前，她最好再等等。'
WHERE `ID`=97007 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

UPDATE `quest_template_locale`
SET `LogDescription`=REPLACE(`LogDescription`,'皇家监工Bauhaus','皇家管理人巴哈乌斯')
WHERE `ID`=97006 AND `locale`='zhCN' AND `LogDescription` LIKE '%皇家监工Bauhaus%';

COMMIT;
