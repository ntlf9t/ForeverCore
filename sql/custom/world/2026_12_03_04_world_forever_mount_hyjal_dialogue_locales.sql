-- Hyjal quest dialogue, localized titles/names and NPC interaction speech.
-- Quest dialogue comes from the cited 71091 live text snapshot. Chinese titles/names are from the Wowhead Forever CN pages/list.
-- Safe to run again: rows and custom SmartAI links are replaced by key.

START TRANSACTION;

-- Chinese quest titles (158 quest pages).
DELETE FROM `quest_template_locale` WHERE `ID`=93848 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93848,'zhCN','大功告成',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90647 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90647,'zhCN','山岳法杖',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93269 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93269,'zhCN','巅峰邮递',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93197 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93197,'zhCN','恢复通讯',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93406 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93406,'zhCN','未冻结的货物',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96931 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96931,'zhCN','向山顶进发',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96322 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96322,'zhCN','苦涩的复仇',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92335 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92335,'zhCN','军团高地的灰烬',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92169 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92169,'zhCN','清算黑棘契约',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92833 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92833,'zhCN','维罕之陨',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96321 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96321,'zhCN','垂死的神灵',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93510 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93510,'zhCN','唤醒记忆',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92317 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92317,'zhCN','窃取的生命',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96558 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96558,'zhCN','士兵的慰藉',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93422 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93422,'zhCN','黑棘封锁',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=99670 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (99670,'zhCN','再访杰雷曼',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93615 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93615,'zhCN','大猫与小猫',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96550 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96550,'zhCN','战斗回忆',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92102 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92102,'zhCN','赞颂',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92446 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92446,'zhCN','挠头者',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92009 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92009,'zhCN','厚望之箱',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92328 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92328,'zhCN','攻城机械学',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92329 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92329,'zhCN','惹是生非',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93444 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93444,'zhCN','诱杀野兽',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96930 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96930,'zhCN','善变的乌鸦',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92101 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92101,'zhCN','升降梯上的传承',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96561 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96561,'zhCN','最后的遗愿',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97490 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97490,'zhCN','消雹解怨',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92171 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92171,'zhCN','飞向高空',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95769 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95769,'zhCN','穿针引线的解决之道',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96964 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96964,'zhCN','一个聪明的家伙',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93773 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93773,'zhCN','契约',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90865 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90865,'zhCN','观察者之眼',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97010 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97010,'zhCN','盲目的复仇',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96939 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96939,'zhCN','生与死的平衡',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92591 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92591,'zhCN','最终之死',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95611 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95611,'zhCN','敬意仪式',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96494 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96494,'zhCN','风暴聚集',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93551 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93551,'zhCN','赞颂',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92959 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92959,'zhCN','垂死的古树',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96435 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96435,'zhCN','罪有应得',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92500 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92500,'zhCN','天空的碎片',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93747 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93747,'zhCN','化兵为绿',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97119 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97119,'zhCN','大厨上阵',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92017 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92017,'zhCN','净化之风',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95316 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95316,'zhCN','实验方法',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93567 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93567,'zhCN','末路交汇',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92592 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92592,'zhCN','最终之死',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91698 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91698,'zhCN','树皮突围',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92100 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92100,'zhCN','远离此地',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96255 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96255,'zhCN','融合的骨髓',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93127 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93127,'zhCN','山顶哨兵',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96131 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96131,'zhCN','老顽固-老朋友',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92433 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92433,'zhCN','大厨上阵',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97001 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97001,'zhCN','索耶的遗产',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92008 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92008,'zhCN','顶级零件',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91883 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91883,'zhCN','天空领主之矛',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90702 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90702,'zhCN','被惊扰的坟墓',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92011 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92011,'zhCN','废墟寻宝',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93547 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93547,'zhCN','棘手的办法',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92016 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92016,'zhCN','寻根究底',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96979 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96979,'zhCN','神圣的甘泉',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91564 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91564,'zhCN','修理成瘾',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97009 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97009,'zhCN','玛瑞昂的痛苦',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93952 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93952,'zhCN','力量带来平衡',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96983 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96983,'zhCN','亚史罗的疾风步',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93521 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93521,'zhCN','诸神僭越者',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96301 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96301,'zhCN','强力洗涤',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92533 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92533,'zhCN','扭曲的工具',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96303 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96303,'zhCN','记忆迷雾',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96302 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96302,'zhCN','阿克蒙德的安息',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96971 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96971,'zhCN','智取恶魔',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96959 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96959,'zhCN','剑圣的篝火',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91794 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91794,'zhCN','先祖之旗',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97000 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97000,'zhCN','记忆的纹理',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96676 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96676,'zhCN','揭开黑棘契约的面纱',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91923 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91923,'zhCN','苦涩的塞拉斯图斯',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95317 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95317,'zhCN','笔记-笔记-还是笔记',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95026 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95026,'zhCN','终结枯萎',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90854 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90854,'zhCN','恶劣天气下的皮革',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91696 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91696,'zhCN','狩猎时节',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93584 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93584,'zhCN','终结狂热',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93830 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93830,'zhCN','海加尔之水',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92609 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92609,'zhCN','飞舞之羽',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91755 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91755,'zhCN','翠叶凝膏',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92094 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92094,'zhCN','rocket-gnomes',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96999 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96999,'zhCN','包裹的归还',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93825 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93825,'zhCN','缚皮之赐',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96559 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96559,'zhCN','空投补给',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96529 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96529,'zhCN','肖尔的交易',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96003 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96003,'zhCN','汲取恶意',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96796 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96796,'zhCN','林中工坊',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92702 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92702,'zhCN','伸出援枝',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93759 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93759,'zhCN','大自然的馈赠',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97007 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97007,'zhCN','木材的遗留物',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92189 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92189,'zhCN','back-to-the-grind',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93617 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93617,'zhCN','猎物与捕食者',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95380 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95380,'zhCN','丰富的来源',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=94504 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (94504,'zhCN','树皮部族的起点',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93383 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93383,'zhCN','内部承压',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95273 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95273,'zhCN','water-of-hyjal',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91697 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91697,'zhCN','拜见长者',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=94479 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (94479,'zhCN','变废为宝',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95027 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95027,'zhCN','飞舞之羽',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93834 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93834,'zhCN','掘地甲虫',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96616 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96616,'zhCN','抚慰伤痛的草药',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96252 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96252,'zhCN','蒙尘的珍宝',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92960 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92960,'zhCN','被吸取的短暂精华',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93831 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93831,'zhCN','甜爪果酱',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96077 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96077,'zhCN','贝尔的戒指',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95107 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95107,'zhCN','deeproar-down',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90750 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90750,'zhCN','又有活儿干了',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92014 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92014,'zhCN','狐狸老窝',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93407 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93407,'zhCN','爪中荆棘',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96957 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96957,'zhCN','骨头-甜蜜的骨头',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96992 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96992,'zhCN','补充物资',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92449 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92449,'zhCN','终结枯萎',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92015 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92015,'zhCN','臭鼬禁区',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95318 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95318,'zhCN','灰烬的滋味',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92064 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92064,'zhCN','逃脱树牢',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92593 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92593,'zhCN','腐化雪崩',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93827 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93827,'zhCN','风袭结界',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93833 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93833,'zhCN','残忍的智慧',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=97006 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (97006,'zhCN','公证的索赔',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91770 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91770,'zhCN','树皮之痛',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92594 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92594,'zhCN','算是引火柴吧',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93832 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93832,'zhCN','shatter-the-stonewatchers',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95379 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95379,'zhCN','甜蜜的复仇',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93828 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93828,'zhCN','地穴草药',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95319 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95319,'zhCN','水晶收集',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95568 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95568,'zhCN','新季节的种子',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96978 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96978,'zhCN','暴力的鹿肉',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91688 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91688,'zhCN','前往永恒之巅',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96998 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96998,'zhCN','部落的色彩',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95378 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95378,'zhCN','多头蛇之首',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=93826 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (93826,'zhCN','威震死木',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95248 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95248,'zhCN','前往永恒之巅',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95320 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95320,'zhCN','一个好奇的问题',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96833 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96833,'zhCN','毒液之口',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96991 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96991,'zhCN','小径援助',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96830 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96830,'zhCN','远视指引',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=90487 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (90487,'zhCN','古树盟友',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95766 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95766,'zhCN','羽毛朋友',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96666 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96666,'zhCN','建立羁绊',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95569 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95569,'zhCN','雏鸟的希望',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95108 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95108,'zhCN','mystic-mix',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96262 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96262,'zhCN','刺手的松果',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96296 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96296,'zhCN','恶臭的腐蚀',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=94782 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (94782,'zhCN','西部哨所',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92111 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92111,'zhCN','挚友与毛皮',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91881 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91881,'zhCN','西部哨站',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96145 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96145,'zhCN','越过翎羽与利爪',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95793 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95793,'zhCN','遏制恶魔的狂潮',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=91754 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (91754,'zhCN','抹点泥巴',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92147 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92147,'zhCN','高羽帮手',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=96025 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (96025,'zhCN','乌鸦的飞翔',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=95218 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (95218,'zhCN','千篇一律',71139);
DELETE FROM `quest_template_locale` WHERE `ID`=92521 AND `locale`='zhCN';
INSERT INTO `quest_template_locale` (`ID`,`locale`,`LogTitle`,`VerifiedBuild`) VALUES (92521,'zhCN','the-demon-tower',71139);

-- Incomplete-quest dialogue (36 live progress records).
DELETE FROM `quest_request_items` WHERE `ID`=90647;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (90647,'What brings you to the summit, $c?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93269;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93269,'Have you finished the trip?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93197;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93197,'You look like you got something for me!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93406;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93406,'How goes the search for the missing mail? I bet those yetis in the hills near here have it!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92335;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92335,'How fares your search for something to aid our work?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92169;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92169,'Can I help you?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93422;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93422,'We must stop the Blackthorne druids from extending the Wild King''s reach!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92009;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92009,'Haven''t found yourself around Winterspring either, huh? That''s okay, I''ve got plenty around here to do in the meantime!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93444;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93444,'Ghansurok is as noxious as it is ferocious. You must not hesitate.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=90865;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (90865,'Tread carefully. Their eyes are upon us.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92500;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92500,'How fares your search for something to aid our work?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92017;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92017,'Hippogryphs may yield their feathers without difficulty, but be cautious--the chimaera are prone to corruption, being drawn to the sulfurous vapors. They can be twice as vicious as the smaller birds.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92592;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92592,'We will never be safe until da reanimator is destroyed!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=91883;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (91883,'Have you found Zarrat? Her cunning is considerable.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92011;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92011,'<Kaylaena is talking to herself while searching her workshop.>



...Where did I put that micro-spanner? 



Oh don''t mind me, I''ve already stabilized the mana cells. The spanner''s for the NEXT job!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96979;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96979,'I need to spend more time in the hills. This thin air demands much from the body.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=97009;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (97009,'Demons are meant to be slain. With their own cruel implements we will hasten their deaths.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93521;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93521,'What is that book?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96301;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96301,'The potency of the Well of Eternity, and its various effects, seem to always be shifting.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92533;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92533,'Do not carry their cursed weaponry long, we do not yet know what affliction is possible by mere handling.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96303;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96303,'The spirits of our kaldorei ancestors will never truly disappear from these lands, but we can assist them on their journey.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96971;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96971,'Oh, you''re back already? Did you have a chance to use that fox fur I gave you? I promise the results will be amusing.



<Renalard grins at you with a mouth filled with too many teeth.>',71091);
DELETE FROM `quest_request_items` WHERE `ID`=91794;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (91794,'You brought me some symbols to show off?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92609;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92609,'You be findin'' dem nice, long feathers now, hm?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96999;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96999,'Life by da sea? Shore be nice.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93825;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93825,'The trees with shade around their lower bark hide the most Moonveil moss.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96616;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96616,'Have you brought the herbs? My eyesight isn''t what it used to be after the war, and after my injury I am not as stable on my feet as I once was as a young orc.



<Ortak smiles sadly.>



Such is the price of war and time. Though it seems you may know of these sorrows yourself. It seems life has not been kind to you. I hope you have found more peace in your... new life.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96252;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96252,'I mourn that my sisters'' blood had not even cooled before these prized possessions were ripped from their bodies.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92960;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92960,'Find anything peculiar?',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93831;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93831,'On the wide hill, if a dark shape looms on you, duck and hide!',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93407;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93407,'The sting of the thorns is a small price to pay now, so that we may assure our future security.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96957;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96957,'Have you collected the bones I asked for? I am sure it seems like an odd request.



Admittedly it is much slower for one such as myself to collect them. There are only so many bones I can delicately grasp in my talons before I accidentally crush them to powder.



<Marrosis sighs, looking annoyed.>



Before you ask; no, I have no intention of building some kind of shrine. That was HER suggestion. That is the last time I ask for any ideas from her or her flock.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=93827;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (93827,'Harpy magic is raw and primal, able to be shaped by sages.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96998;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96998,'Days be gettin'' faster...',71091);
DELETE FROM `quest_request_items` WHERE `ID`=96991;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (96991,'If you''re looking for a place to rest, try the remains of the inn just down the road south of here.',71091);
DELETE FROM `quest_request_items` WHERE `ID`=92147;
INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES (92147,'You can find the nests of the Wormwings all over this plateau. Bring me their feathers as proof of your strikes against them.',71091);

-- Quest completion dialogue (67 live complete records).
DELETE FROM `quest_offer_reward` WHERE `ID`=93848;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93848,'I am relieved to know that the magic we created was effective. It seems that this "oldstone" had at least one more bit of useful magic inside of him. I will also consider Tiala''s offer... perhaps. 



We have done good work together, and I hope that you will not forget this lesson: the wilds are bounteous, and beautiful, and they are worth protecting.



I give you one last gift, a memento of our time together.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=90647;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (90647,'<Tiala studies the enchanted wand as you relay what has occurred in your journey so far.>



Ketharas created this... to combat Ve''han Talongrasp? This is incredibly fortuitous timing, $N. Ve''han and his Blackthorn Pact forces have been wreaking havoc here at the peak as of late.



I think I know just the way to test this magic.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93269;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93269,'Ah, you''ve returned with mail from abroad! I''ll make sure this is distributed to the correct people. Thank you so much.



We''ve all been so busy with problems up here that nobody has time for the mundane details!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93197;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93197,'So, all the latest news from the mountain! I''ll get this into the post and out to the right people.



In the meantime, while you''re here...',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93406;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93406,'Hey, you got all the missing mail!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96931;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96931,'Ah, dirtwa-, I mean mortal! What has brought you to my domain?



<Jereman listens to you as you recount your adventure on Hyjal with what appears to be a bemused expression.>



I see you have met the brightest and most clever bird of my flock. She is, of course, beloved by all. Only second to myself, naturally.



She was right to send you to me. So, that oldstone needs to draw upon the power of the Wild Gods, does he? Very well, then.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96322;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96322,'<The crow looks bemused as you recount your time with Felflick and what you''ve learned.>



Oh, no. The key didn''t work? Shame. I guess any old key you find in the dirt might not be the correct one, hum? But what would a little crow like me know of such things?



And you''re sure they said the word ''Blackthorne''? Interesting.



Anyhow, two demons with one stone as they say. It would seem we''ve at least stemmed the threat for the time being.



Well done, dirtwalker. I hereby pronounce you as my underwing!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92335;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92335,'Excellent, this pinch of ash provides just the sympathetic connection to make this magic work. It troubles me to use demonic remains as an ingredient, but I can set that aside for the greater good it can provide.



Well done, $N.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92169;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92169,'While you were away, our scouts returning from patrol brought terrible news! They saw members of the Blackthorne Pact dragging another captive Wild God into the lair of Ve''han Talongrasp.



The time for testing is over, $N.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92833;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92833,'At last! With Ve''han gone, the cult will be in disarray. We can safely bolster our defenses and, if we''re lucky, maybe even retake part of the summit.



As powerful as Ve''han was, I suspect that his power pales in comparison to his master, the Wild King.



If allowed to harm more of the Wild Gods, the Blackthorne Pact could damage the balance of nature on Mount Hyjal forever.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92317;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92317,'Ah, this is perfect. Thank you, $N. I am impressed you were able to meet with Marrosis. He can often be difficult to converse with. He is correct; this is exactly what we needed.



Once added to our spell, this Drop of Stolen Life should strengthen its ability to draw out stolen power by acting as a counterbalance to the essence of life we already have and the strange energies of the staff.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93615;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93615,'Ah, the young ones are rambunctious and curious. As products of wild magic they lack the fear drive of mortal creatures as well, which makes their rearing... challenging. Soon they will sleep, and dream, and then they will make mischief once more.



As a token of my esteem, I gift you with this shed claw. Keep sharp memories with it.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96550;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96550,'It''s... it''s too much, yet. The darkness in my mind clouds how I remember it.



Could he be in the same torpor, restless as I was? Soul suffocated by the stench of walking amongst the dead?',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92446;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92446,'Dat is a great prize dat you have brought, and it will go in a place of honor in our village. You have saved us from much hardship. Thank you, $N.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92009;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92009,'Hey, you made it back in one piece! I knew you could do it, and that crate looks no worse for the wear!



Let me take care of those inverted mana cells, I know how much trouble they are to ship in a package. That... may have been why I was putting off this chore for so long.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92328;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92328,'Alright, that didn''t go quite to plan. Thanks for giving it a crank, at least we know only a few parts are faulty and not the whole engine.



There''s still plenty here that is working, though! I''ve got an idea of how we might still make use of this stationary artillery.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92329;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92329,'Better off being the glaive thrower that takes the brunt of it than us. Well, judging by how angry you made it, Ghansurok didn''t like that very much and will think twice about loitering around Hyjal now.



Thanks again for all your help, I learned so much! The next project will be more than that old war machine ever could''ve been.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93444;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93444,'The skies and hills will be much safer now. Thank you, $N. We''ve been suffering that poisonous venom for too long.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96930;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96930,'Greetings again, Dirtwalker! You are still alive, it seems. It would also seem you''ve talked to that oldstone-in-the-cave, Ketharas.



So, what have you learned since last we spoke, hmm?



<The crow listens intently as you explain the journey Ketharas has sent you on thus far.>



A mortal... did this? Yes, yes, yes. You will need the aid of the other gods of Hyjal, indeed. Luckily for you, I think I may know just the benevolent bird to get your flight started!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92171;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92171,'Ketharas sent you? He left us abruptly and has isolated himself for years. Yet now he deigns to ask for aid from the druidic order?

No, I will not turn you away. The threat you face sounds grave, and the Druids of the Talon will do our duty to the mountain.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96964;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96964,'Well, well, well. How unexpected! A mortal here on Hyjal that is willing to risk life and limb to come and visit me in my abode. What brings you to my lands, hmm?



<Renalard''s mischievous expression grows and he bares his teeth in what appears to be a wide grin.>



Ah, so it was Jereman who sent you! Well, why didn''t you say so sooner? My, it has been some time since she came flapping about here last. Naturally I do have the answers to this little puzzle she has sent my way.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93773;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93773,'This is terrible. Why would a druid do this to a Wild God? 



As for this "Pact"... I''ve heard whispers of a group of apostate druids that broke away from the Circle. The Blackthorne Pact, they call themselves... but I''d never have dreamed that they would be capable of something like this.



This is terrible. Just terrible.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=97010;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (97010,'Well struck. From above, they broke quickly--just as planned.



You earned this. It will see effective use in your capable hands.



One day I will walk beside others again. When Hyjal is clear of demonic menace once and for all. There is always another front, another corrupter to end.



Be the demons'' fear.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96939;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96939,'What have we here? An $r that speaks? Well this is... new. I''m not used to my food speaking to me by choice. Curious. I do wonder what could have possibly possessed you to come to me. You realize I eat corpses.



<Marrosis stares down his beak at you with a dour, and almost tired expression.>



Oh. You were sent here by HER weren''t you? I do hope she didn''t accompany you.



<He looks to the sky with the closest expression to a scowl a bird can make.>



The last thing I need is for that old crow to stick her talons in my business again.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96435;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96435,'<There is something deeply unsettling about this bone pile. Perhaps caution would be wise?>',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92500;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92500,'The Jewel of the Horizon! With just a touch of its power, we should be able to bring down Aviana''s blessing upon our work.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92017;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92017,'This is a noble gesture, $N. Your own reverence, will, and purpose is already bound to these items, joining the spirit of the animal. With the wisdom of the wind bound within, this will aid our incense in stilling the airs from fright and horror.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=95316;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (95316,'Ha! I could see the explosions from here. That will set those meddling mortals back for at least a while.



Well done, dirtwalker, well done!



<The crow lets out a series of strange caws you realize is laughter.>



Don''t fret, the land will eventually heal. You have done much to start the process, and for that both myself and the mountain thank you.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92592;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92592,'Dis is a glorious victory. Well done. Now we destroy dis amulet, and we have a chance to finally be rid of da Scourge.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92100;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92100,'You see a well-worn, embroidered leather scabbard lying inconspicuously on the stone.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96255;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96255,'Whoa, what happened to you? You look terrible. I mean, you did anyway, but you look extra terrible and caked with goo.



<Felflick listens as you recount the slime encounter and grins.>



Really now? Fascinating. I guess the slime eating the first ''Master of Slimes'' warlock did something, and the newly added warlock bones gave it a bit of awareness? I wonder if their minds all fused together at the end.



Well regardless, I''ll keep that little gem in the back of my mind for later.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93127;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93127,'Well done. Your ability to slip through their encampments and enable our sentry stones to establish their bond with our sentinel''s sight is a considerable boon to our efforts, $N.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96131;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96131,'<Ketharas gently takes the staff and feather from you. He holds the feather in his palm for a moment and closes his eyes, then frowns deeply.>



Come, $c, you must tell me all about this staff you have found.



This magic... I feel that this could be the beginning of a very important turning point for us here on the mountain. For good, perhaps? More likely, I fear, it is for ill.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92008;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92008,'Yes, of course I have Kaylaena''s order. I was wondering when she would pick it up!



Every time she gets an order picked up, it''s a new face I see running errands for her! What''s she up to now anyway? Still trying to make the perfect trinket to fend off rogues in duels?',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92011;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92011,'You pulled off way more than I expected! That looks great! Who needs mining and blacksmithing when you''ve got perfectly good hands to simply TAKE things with!



While you were gone, I nearly finished up the battery cells and made some upgrades to enable me to control the Glaive Thrower from this console. Talk about power shifting!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93547;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93547,'The brambles become our protectors now. Predators know to shy away from the thorns, and we can sleep a little easier.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96979;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96979,'The way ahead is clear if I stay on the road? Harpies are exactly the kind of enemy I''m trying to avoid. 



Thank you, and for refilling the gourd. I hope you took the time to refresh yourself at the falls while you were there.



When I perform my rituals of blessing, I will use this water to honor the mountain''s past and its caretaking spirits.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=97009;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (97009,'A worthy offering.



Wicked protrusions--horns, spines, armor--shatter into cruel shards. Even in ruin, they hunger to wound.



I will bind these spikes and enhance them with my own runic fire. Let the Legion feel their own strength turned against them. Let them feel the fear that they have struck into the hearts of mortal races.



Their pain is my purpose.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93952;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93952,'You bring hope to our tribe. The chance to be friends is clear. Thank you, with your help the trees can stay tall and strong.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96983;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96983,'The fall of one of their commanders has weakened the Legion''s nerve. The chaos will allow my blade to cleave their divisions wide apart.



You have fought beside me at a decisive moment, and your resolve has not wavered. For that, you have my regard. May the mountain''s spirits judge you worthy of what you carry forward.



Part of our rite is to pass on weaponry. This is yours now. Value what life in it still remains.



Our paths may cross again, but they do not run together. Farewell.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93521;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93521,'This explains much. Ve''han''s notes describe how the Wild King brokered a deal with the warlocks of the Ashen Reign. He has combined their soul-prisons with his druidic magic to trap and siphon the Wild Gods.



Ve''han seems to have been trying to emulate this magic for himself. If what we witnessed was unskilled imitation, I shudder to think what the true architect of this magic could be capable of.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92533;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92533,'There''s a darkness about you while you bear these armaments. I will unburden you, and with the Earthmother''s blessing, we may have a chance of reversing this wickedness.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96971;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96971,'Ha HA! I watched you from here. Ah, to hoodwink a demon. It''s not difficult, but it''s always entertaining!



Now that I have a whole pile of these supplies... well, you don''t need to worry about that. I guarantee they''ll be put to good use. You can thank me later!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96959;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96959,'The demon commanders will be drawn out by the smell of these bonfires being lit anew.



This is our chance to end their reign.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=91794;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (91794,'Hah, wonderful. Dese symbols of da Horde be a great way to keep everyone motivated, and to show da Alliance dat dey better remember who''s on top!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=95026;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (95026,'A true hunter, eh? You bringin'' da safety to us here.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93584;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93584,'What a mess. Druids having to fight other druids... I never thought it would come to this.



Hopefully we can get this all sorted out soon.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92609;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92609,'Dem do just fine.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96999;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96999,'Dis... dis be his. My big brudda, Qujo. So many seasons gone by, an'' da cloth still hold his mark. Da spirits be kind to leave somethin'' behind.



My brudda walked da old paths wit'' pride. He hunted so others could sleep.



Ya bring him home when ya bring dis back. Dat matter. More den gold, more den words.



Sen''jin gonna honor both ya names ''round the fire tonight.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96003;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96003,'Astonishing. I''ll share our findings with the others. Perhaps now is our time to reclaim the area once and for all.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93617;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93617,'Enough! You have proven my kin and I are no match for your brutality.



You seek to return us to our meek lives and violent deaths? So be it. Even so, this is MY domain, and though you have shown you have no trouble harming my kin you are not welcome to openly prey on them. You would do best to leave this place, mortal.



Go then, scurry back to your dark-feathered master. Tell her we will relent... for now.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=91697;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (91697,'<The elder sniffs you.>



You have to work on that smell. Too clean. Berries give you sweet scent.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96616;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96616,'Ah, thank you, $c. This is direly needed. Though it will not purge the infection, it will help ease the suffering as the infection takes its course.



Unfortunately there is little else I can do for my fellows at this point but offer them wisdom and soothe their pain.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96252;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96252,'Though they may look like simple bangles to the outsider, each piece is a treasured part of our history, and an important part of a harpy''s coming of age. Only those that have become adults may don ornamentations.



The blood smeared across them pains me, but it will help me remember the travesty that has occurred here. Hopefully when these are passed to the next generation, the weight of the lives lost will not be as heavy as it is today.



Thank you, $c.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92960;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92960,'Fascinating specimens. The closer they are in proximity to one another, the louder they hum. It''s as if they''re attracted to each other. Probably dangerous to intermingle this with other magical objects or energies, but maybe we can do something with them by themselves.



Let''s have a closer look.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93831;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93831,'<Osi immediately pops one into her mouth.> You found some ripe ones! Thanks, I will start to make jam now.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=93407;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (93407,'Now, with these seeds, we can grow a stronger defense for us.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96978;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96978,'Stay back, wielder of fire and metal! Perhaps you are accustomed to my kind being your prey, but no more!



Jereman is not the only god on this mountain. Take care, mortal, lest you cross a power greater than your own. You meddle in the affairs of gods at your own peril!',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=95248;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (95248,'Yeah, we know about the survivors in the village.



Fandral gave us specific instructions not to interact with them.



No, I don''t know why. Fandral says a lot of things that I don''t agree with. Not that I always follow rules... sometimes I''ve dropped off a little food just outside the village when nobody''s looking.



But he won''t let us help them off the mountain. Doesn''t want them "interfering" with things up here. I guess he has other plans.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96991;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96991,'Galvinquam''s bags will join the other gear we''re restoring. I see he carried more than he thought--there are tools tucked in here that will serve us as we rebuild.



You''ve eased his journey and given us time to prepare a proper welcome for one raised on the low plains. The mountain asks much of those who climb it for the first time.



Thanks to you, his heart will meet the summit with strength left to give.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96830;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96830,'If the sight of you wasn''t enough, your words confirm it, then. Travelers have returned to Hyjal!



This warrior you met imparting mountain mercy is right--I have shared visions and sights during ancestral calling and channeling.



These flying terrors have become poisoned, worse to encounter than the demonic wings they replaced. We will stay on guard from the skies.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96296;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96296,'<Phoebe cringes as you show her the corrupted knots from the nearby trees.>



This is far worse than I was hoping. With the Wormwings taking over, the infection has spread much faster than previously. My sisters and matrons were originally the ones overseeing the removal of it.



Removing these corrupted knots will not completely fix the problem, but is akin to lancing an infected wound. It will help, even if only a little.



Thank you for taking the time to care for my home, $c.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=94782;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (94782,'How many Scourge you have ta kill on da way here? Never mind, we just don''t see too many people out here. Da village been trapped in dis corner of da mountain for a long time.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92111;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92111,'Yes, I could tell a new face must be here. No fur nor fang, and a fresh smell to keep.



<Osi sniffs you thoughtfully.>',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96145;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96145,'You have found the Shrine of Aviana, traveler, and we two--myself and Skylord Omnuron--are its last guardians.



The Wormwings would exterminate us if they could, but we defend this place with the grace of the sky goddess. Her dream lives on through us.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=92147;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (92147,'With these losses, the Wormwings will surely be think twice about their brazen attacks. It is my hope that someday they submit themselves to the judgement of Aviana and atone for their crimes. Until then, we will not suffer them to live.



Remain vigilant, $c. They are likely to continue to be hostile, especially after we have returned their aggression.',71091);
DELETE FROM `quest_offer_reward` WHERE `ID`=96025;
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES (96025,'You''ve certainly earned quite the reputation here. Pleasure to finally meet you.',71091);

-- Chinese names for the restored Hyjal entities.

-- Chinese names for quest-related gameobjects.


-- Complete UTF-8 zhCN entity names.
DELETE FROM `creature_template_locale` WHERE `entry`=40833 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (40833,'zhCN','蒂亚拉·白鬃',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=228216 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (228216,'zhCN','努米',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=243815 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (243815,'zhCN','塞贝利亚',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=243855 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (243855,'zhCN','托隆·石蹄',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=244425 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (244425,'zhCN','树皮女族长',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=244511 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (244511,'zhCN','泽特干',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=244512 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (244512,'zhCN','奥塔克·隆戈克',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=244517 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (244517,'zhCN','塞菲拉·长明',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=248366 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (248366,'zhCN','梓木',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=248367 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (248367,'zhCN','紫兰',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249052 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249052,'zhCN','枯须',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249234 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249234,'zhCN','“重拳”约翰·迪拉斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249235 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249235,'zhCN','凯莱娜·春语',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249549 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249549,'zhCN','芬维克·拨条',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249550 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249550,'zhCN','温祖特·拨条',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249845 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249845,'zhCN','臭鼬',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=249968 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (249968,'zhCN','赫纳兹·枪焰',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=251340 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (251340,'zhCN','追猎者',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=251488 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (251488,'zhCN','甘苏罗克','山丘枯萎者',71139);
DELETE FROM `creature_template_locale` WHERE `entry`=254131 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (254131,'zhCN','啸天者欧穆隆',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=254501 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (254501,'zhCN','树枝',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=254644 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (254644,'zhCN','个人生存包',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=254915 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (254915,'zhCN','希萨莉·黑鸦',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255009 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255009,'zhCN','战争精英',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255038 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255038,'zhCN','第三次战争老兵',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255151 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255151,'zhCN','瑞林·石刺',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255191 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255191,'zhCN','战争精英',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255683 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255683,'zhCN','沙拉卡尔',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=255693 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (255693,'zhCN','卡拉斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256222 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256222,'zhCN','凯萨拉斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256626 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256626,'zhCN','芬纳·苔鬃',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256627 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256627,'zhCN','长者迷雾之爪',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256629 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256629,'zhCN','达拉·菲尔茂',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256646 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256646,'zhCN','欧西·雾爪',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256650 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256650,'zhCN','长者松语者',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256660 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256660,'zhCN','索邦·树液爪',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=256978 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (256978,'zhCN','布莱鲁法',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=257753 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (257753,'zhCN','好奇的乌鸦',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=259695 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (259695,'zhCN','雷纳拉德',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=260373 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (260373,'zhCN','死木坐埚',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=260374 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (260374,'zhCN','死木坐埚',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=260661 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (260661,'zhCN','苏玛·苔鬃',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=260825 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (260825,'zhCN','菲比·高羽',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=262036 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (262036,'zhCN','废弃弩炮',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=263406 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (263406,'zhCN','伊莲娜·月语',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=263757 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (263757,'zhCN','弗尔克',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=263807 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (263807,'zhCN','炼金工作台',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=263808 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (263808,'zhCN','疫病工作台',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=264089 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (264089,'zhCN','艾露尼斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=264521 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (264521,'zhCN','戴索尔·布雷兰',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=264707 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (264707,'zhCN','弗尔克决定目标',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=264715 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (264715,'zhCN','小精灵',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=264795 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (264795,'zhCN','玛恩·尤霍恩',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=265375 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (265375,'zhCN','战争精英',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=265586 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (265586,'zhCN','塞莱恩',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=265788 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (265788,'zhCN','卡尔汀赞',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=265866 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (265866,'zhCN','特里格·铁手',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=266513 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (266513,'zhCN','术士遗骨目标',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=266802 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (266802,'zhCN','萨克·戈拉克斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=266803 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (266803,'zhCN','昆图斯·温沃斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=266886 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (266886,'zhCN','损毁飞行器',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=266887 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (266887,'zhCN','损毁投石车',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267097 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267097,'zhCN','玛瑞昂·塔勒马凯斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267109 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267109,'zhCN','加尔文奎姆·叶桳',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267113 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267113,'zhCN','玛罗西斯',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267121 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267121,'zhCN','亚史罗',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267158 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267158,'zhCN','杰雷曼',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=267917 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (267917,'zhCN','投刃车齿轮',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=268168 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (268168,'zhCN','莉丝贝尔·高羽',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=268220 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (268220,'zhCN','萨德巴克目标',NULL,71139);
DELETE FROM `creature_template_locale` WHERE `entry`=278305 AND `locale`='zhCN';
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES (278305,'zhCN','维利西安','野性古神',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=613773 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (613773,'zhCN','灰烬土壤',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=617129 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (617129,'zhCN','干枯的悬挂草药',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=650234 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (650234,'zhCN','松动的齿轮',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651262 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651262,'zhCN','无名墓穴',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651409 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651409,'zhCN','腐化增生',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651430 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651430,'zhCN','腐化增生',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651979 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651979,'zhCN','北方哨兵石',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651986 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651986,'zhCN','南方哨兵石',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=651987 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (651987,'zhCN','西方哨兵石',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=652438 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (652438,'zhCN','雕刻',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=652449 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (652449,'zhCN','骨堆',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=654121 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (654121,'zhCN','绣花剑鞘',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=654126 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (654126,'zhCN','风化的锚',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656668 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656668,'zhCN','南方篙火',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656669 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656669,'zhCN','东南篙火',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656786 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656786,'zhCN','巨魔遗骸',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=656815 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (656815,'zhCN','旧衣柜',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=659199 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (659199,'zhCN','灰烬土壤',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=659200 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (659200,'zhCN','灰烬土壤',71139);
DELETE FROM `gameobject_template_locale` WHERE `entry`=710894 AND `locale`='zhCN';
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`) VALUES (710894,'zhCN','书架',71139);

-- Interaction speech used by the restored SmartAI chains.
DELETE FROM `creature_text` WHERE `CreatureID` IN (249845,35419,254644,265375) AND `GroupID`=0 AND `ID`=0;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`comment`) VALUES 
(249845,0,0,'The skunk lowers its tail and retreats.',0,0,100,'Area Denial Skunks repel feedback'),
(35419,0,0,'The left and right gears lock into place.',0,0,100,'Siegecraft objective feedback'),
(254644,0,0,'Personal Survival Pack safely discharged.',0,0,100,'Contents Under Pressure objective feedback'),
(265375,0,0,'The veteran finishes telling his story.',0,0,100,'Ends Meet objective feedback');
DELETE FROM `creature_text_locale` WHERE `CreatureID` IN (249845,35419,254644,265375) AND `GroupID`=0 AND `ID`=0 AND `Locale`='zhCN';
INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`) VALUES
(249845,0,0,'zhCN','臭鼬放下尾巴，退开了。'),
(35419,0,0,'zhCN','左右齿轮已经锁定到位。'),
(254644,0,0,'zhCN','生存包安全机制已解除。'),
(265375,0,0,'zhCN','老兵的故事讲完了。');
-- Speech-linked SmartAI actions.
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=249845 AND `id` IN (0,1)) OR (`entryorguid`=35419 AND `id` IN (0,1,2)) OR (`entryorguid`=254644 AND `id` IN (0,1)) OR (`entryorguid`=265375 AND `id` IN (0,1)));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES 
(249845,0,0,1,64,0,100,0,0,33,249845,7,'Skunk gossip - repel without killing'),
(249845,0,1,0,61,0,100,0,0,1,0,1,'Skunk linked speech'),
(35419,0,0,1,8,0,100,0,68503,33,267917,7,'Glaive Thrower spell click - gears adjusted'),
(35419,0,1,2,61,0,100,0,0,33,251340,7,'Glaive Thrower linked battery credit'),
(35419,0,2,0,61,0,100,0,0,1,0,1,'Glaive Thrower linked speech'),
(254644,0,0,1,19,0,100,0,93383,33,254777,7,'Personal Survival Pack - quest accepted credit'),
(254644,0,1,0,61,0,100,0,0,1,0,1,'Personal Survival Pack linked speech'),
(265375,0,0,1,64,0,100,0,0,33,255777,7,'Veteran gossip - Ends Meet credit'),
(265375,0,1,0,61,0,100,0,0,1,0,1,'Veteran linked speech');
-- Additional Chinese NPC names captured from the checked quest/NPC pages.
-- Additional Chinese NPC names verified from direct Wowhead CN NPC pages.
-- Remaining quest NPC proper names, kept consistent with the checked CN task names and the repository translation style.
COMMIT;
