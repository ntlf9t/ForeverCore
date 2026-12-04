-- Community translations; preserve existing translations when present.
START TRANSACTION;

UPDATE `quest_template_locale` SET `QuestDescription`='你看到那些在山谷里四处游荡的讨厌的受污染灌木了吗？\n\n那些植物很凶，不过有些并不是完全有毒。它们的叶子可以入药。\n\n你能好心帮我取些翠绿的叶子吗？当然，你得先修剪一下它们。'
WHERE `ID`=91755 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='有了你带来的材料，我可以做些简单的药。这些药敷应该能帮到梓木。他年纪大了，你知道的，而且战争期间烧伤得很严重。他的树皮很疼，枝干也酸痛。他是我最好的朋友，我只想让他好受一些！\n\n拿着这些药敷，在他树皮开裂、流出树液的地方多敷一些。'
WHERE `ID`=91770 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我们被困在这山上好多年，一直和天灾军团作战，但从未放弃希望。我们为了生存而战，为了部落而战。联盟也在一起战斗，可我们不会忘记过去，不会忘记流过的血。\n\n往东很远的达尔苟还留着战争时的部落旗帜。恶魔把旗帜残片和遗物当作战利品带在身上，尤其是那些厉害的家伙。给我带一面旗帜和一些纹饰来，我要把它们挂起来，让联盟看看部落依然强大！'
WHERE `ID`=91794 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='术士们已经得到控制，我觉得这片区域尽在我们的羽翼之下了。\n\n<乌鸦满意地郑重点了点头。>\n\n虽然我们在这里的工作完成了，但其他地方还需要你的帮助。作为我的羽翼，我希望你去看看那边出了什么事。\n\n沿着路向西北走，前往古老的燕鸥前哨。一位老朋友正在那里等你！'
WHERE `ID`=91881 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='在我与虫翅鹰身人战斗时，一个名叫扎拉特的鹰身人在这片区域巡逻，残忍地伏击了我。我还没来得及反应，她就抢走了我的长矛。我不知道她想拿它做什么。\n\n那支长矛在我家传了好几代，对我非常重要。如果你在鹰身人中发现扎拉特，就杀了她，把长矛带回来。她行踪隐秘，不容易找到，但若能取回长矛，我会感激不尽。'
WHERE `ID`=91883 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='很久以前降下的邪能激发了疯狂生长的植物，如今它们已经遍布整座山。现在，这些野草和植物愤怒、堕落，还带着毒。\n\n东边的山坡上潜伏着一株巨大的荆棘丛，名叫瑟拉斯特鲁斯。它杀害动物，鞭打其他植物，还以死者的尸体为食。必须消灭它！\n\n只有清除这些杂草，山上的生机才能恢复。'
WHERE `ID`=91923 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='又来了一张新面孔？\n\n瞧瞧我们那些所谓的结界现在的效果，我倒是不该惊讶。下面的邪能情况怎么样？我好几个星期没离开过这间工坊了。对了，既然你在这里，要是你有心帮忙跑跑腿，我还真有几件事可以拜托你。\n\n你不会相信把合适的零件运到这山上有多困难，更别提一般的工程建筑材料了。永望镇的努米那里有我订购的零件，要不要去冰天雪地里跑一趟？'
WHERE `ID`=92008 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='关于这批订货，你得知道一件事。箱底有几个反转魔力电池，我已经尽可能用衬垫保护好了。这些电池受到碰撞时容易放电，如果没有及时稳定下来，里面的能量大约两小时后就会消散。\n\n凯莱娜收到后会知道该怎么处理。不过，如果你打算骑着坐骑上海加尔山，我建议你慢点走。\n\n如果需要重新充能，就回来找我，我会把容器加满。小心点，知道吗？'
WHERE `ID`=92009 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='我需要一点时间决定先按哪张图纸动工。我一直想去旧部落基地看看，那里丢弃的破烂里说不定能淘出些宝贝。\n\n如果你要去那边，而且有地方装东西，留心找找废金属、电线，或者成块的蝙蝠……粪便！听着，那东西有用，真的！\n\n部落营地的遗迹在山上很远的地方，比长者之野的聚居地还要远。'
WHERE `ID`=92011 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='每次我对辛辛苦苦搬上来的物资疏忽几分钟，就有大自然里最厉害的小偷跑来翻箱倒柜，顺手牵羊。\n\n那些该死的狐狸似乎在附近的巨石下面挖了窝。显然，我挖的这个洞给了它们灵感。\n\n我正在想办法。这样吧，给我带些狐狸尾巴回来。我要给它们一个教训，还要把尾巴挂在营地周围，吓跑其他狐狸！'
WHERE `ID`=92014 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='你说你想帮忙？好，我有件事交给你。\n\n你在大热天被臭鼬喷过吗？我告诉你，没有比那更糟的了。那些该死的家伙会让附近的一切都沾上最难闻、最持久的臭味！\n\n一窝臭鼬开始在我的装备箱后面安家。帮我把它们温和地赶出营地范围，等我们能拿到那些装备时，我就考虑分你一些……\n\n这事怎么强调都不为过：别攻击它们——它们一定会喷你！'
WHERE `ID`=92015 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');
UPDATE `quest_template_locale` SET `QuestDescription`='诺达希尔的树根延伸得又远又深，比河岸还粗，比记忆还古老。如此巨大的身躯需要大量养分。在健康的年月里，它们汲取腐朽与新生中的养分，从周而复始的自然循环中获得力量。\n\n但海加尔山受了创伤，它的土地被恶魔的毒液污染。\n\n下到永恒之井最深处，仔细检查那里的树根。我们必须知道它们是否吸收了太多腐化……还是说，世界之树仍能挺过去。'
WHERE `ID`=92016 AND `locale`='zhCN' AND (`QuestDescription` IS NULL OR `QuestDescription`='');

COMMIT;
