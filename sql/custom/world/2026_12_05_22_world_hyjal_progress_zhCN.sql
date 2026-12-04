-- Community translations; preserve existing translations when present.
START TRANSACTION;

INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`) VALUES
(90647,'zhCN','是什么风把你吹到山顶来了，$c？'),
(90702,'zhCN','有什么需要帮忙的吗？'),
(90865,'zhCN','小心行事。他们的眼睛正盯着我们。'),
(91564,'zhCN','搜集材料有什么收获吗？'),
(91697,'zhCN','年轻人，你见过松语者长者了吗？'),
(91754,'zhCN','你带来一大捧肥沃青翠的土壤了吗？山谷南侧到处都能找到。雨水沿山坡流下，带来径流，与落叶一起形成覆盖土，积聚在树下的阴凉处。'),
(91755,'zhCN','你找到多少翠绿的叶子了？那些灌木很危险，可取得药用植物材料的唯一办法就是从它们身上取！'),
(91770,'zhCN','啊，又见面了，小家伙。请原谅……我不太……善于交谈。折磨海加尔山的邪能污染……在我的根和树皮里溃烂。这些旧伤灼烧着……渗出树液……我只想睡觉。'),
(91794,'zhCN','你带来能让我展示的标志了吗？'),
(91883,'zhCN','你找到扎拉特了吗？她相当狡猾。'),
(91923,'zhCN','你找到瑟拉斯特鲁斯了吗？'),
(92009,'zhCN','你也还没到冬泉谷那边去，对吧？没关系，趁这段时间我这里还有很多事要做！'),
(92011,'zhCN','<凯莱娜一边在工坊里寻找东西，一边自言自语。>\n\n……我把微型扳手放哪儿了？\n\n噢，别管我，我已经把魔力电池稳定好了。扳手是用在下一件活儿上的！'),
(92017,'zhCN','取得角鹰兽的羽毛可能并不困难，但要小心——奇美拉容易受到腐化，被硫磺蒸气吸引。它们可能比小鸟凶猛一倍。'),
(92147,'zhCN','这片高原到处都能找到虫翅族的巢穴。把她们的羽毛带给我，作为你攻击过她们的证明。'),
(92317,'zhCN','你见到杰雷曼了吗？希望她的恶作剧给你带来的是答案，而不是更多问题。'),
(92335,'zhCN','寻找能帮助我们工作的东西，进展如何？'),
(92433,'zhCN','找得怎么样了？你给我弄到美味雄鹿小汉堡了吗？'),
(92500,'zhCN','寻找能帮助我们工作的东西，进展如何？'),
(92533,'zhCN','不要长时间携带他们受诅咒的武器，我们还不知道仅仅接触它们会招致什么祸害。')
ON DUPLICATE KEY UPDATE `CompletionText`=IF(COALESCE(`CompletionText`,'')='',VALUES(`CompletionText`),`CompletionText`);

-- These two NPC names match the corresponding creature locale.
UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'Zarrat Wormwing','扎拉特·虫翅')
WHERE `ID`=91883 AND `locale`='zhCN' AND `LogDescription` LIKE '%Zarrat Wormwing%';
UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'凯莱娜 Springbolt','凯莱娜')
WHERE `ID`=92008 AND `locale`='zhCN' AND `LogDescription` LIKE '%凯莱娜 Springbolt%';
-- The source names Mez'dan, although the current quest giver is Kal'tinzan.
UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'Mez''dan','梅兹丹')
WHERE `ID`=95769 AND `locale`='zhCN' AND `LogDescription` LIKE '%Mez''dan%';

COMMIT;
