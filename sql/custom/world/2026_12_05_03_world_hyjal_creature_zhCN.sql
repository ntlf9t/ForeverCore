-- Community translations for observed Mount Hyjal creatures without a zhCN name.
-- Do not replace existing translations or titles.
START TRANSACTION;

INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES
(248395,'zhCN','受污染的灌木',0),
(249051,'zhCN','痛苦的瑟拉斯特鲁斯',0),
(249220,'zhCN','虫翼鹰身人',0),
(249221,'zhCN','虫翼唤风者',0),
(249222,'zhCN','虫翼伏击者',0),
(249551,'zhCN','黑棘教徒',0),
(252096,'zhCN','死木邪能照料者',0),
(252116,'zhCN','死木图腾师',0),
(260422,'zhCN','灰烬侍僧',0),
(260440,'zhCN','布拉沙恩·冥暗',0),
(260443,'zhCN','达兹卡·影眠',0),
(260444,'zhCN','泰娅哈·暗誓',0),
(260818,'zhCN','弗兹莉·爆响',0),
(263394,'zhCN','贝萨泽尔',0),
(264306,'zhCN','苏醒的邪灰软泥怪',0),
(264508,'zhCN','黑棘信使',0),
(264570,'zhCN','黑棘信徒',0),
(265862,'zhCN','恩霍·符文蹄',0),
(265883,'zhCN','查格拉克·锤击',0),
(265895,'zhCN','玛鲁克',0),
(267182,'zhCN','维罕·夺爪',0),
(275174,'zhCN','黑棘祭司',0)
ON DUPLICATE KEY UPDATE `Name`=IF(`Name` IS NULL OR `Name`='',VALUES(`Name`),`Name`);

-- Keep the community quest translations consistent with these creature names.
UPDATE `quest_template_locale` SET `LogDescription`='找到并摧毁痛苦的瑟拉斯特鲁斯，将折断的叶片交给Thylaen。'
WHERE `ID`=91923 AND `locale`='zhCN' AND `LogDescription`='找到并摧毁痛苦的Celastrus，将折断的叶片交给Thylaen。';
UPDATE `quest_template_locale` SET `LogDescription`='使用山岳法杖剥夺维罕·夺爪窃取的力量，然后消灭他。'
WHERE `ID`=92833 AND `locale`='zhCN' AND `LogDescription`='使用山岳法杖剥夺Ve''han Talongrasp窃取的力量，然后消灭他。';
UPDATE `quest_template_locale` SET `LogDescription`='找到战争老兵童年记忆中止水湖岸边的船锚。'
WHERE `ID`=93510 AND `locale`='zhCN' AND `LogDescription`='在止水湖找到战争老兵童年记忆中的那处锚点。';
UPDATE `quest_template_locale` SET `LogDescription`='取回弗兹莉·爆响、泰娅哈·暗誓和达兹卡·影眠的遗骨。'
WHERE `ID`=95378 AND `locale`='zhCN' AND `LogDescription`='取回Frezzlie Popwhiz、Tyaeha Darkoath和Dazka Shadowsleep的遗骨。';
UPDATE `quest_template_locale` SET `LogDescription`='击杀布拉沙恩·冥暗，搜索他的尸体以找到灵魂石。'
WHERE `ID`=95379 AND `locale`='zhCN' AND `LogDescription`='击杀Brashann Grimdark，搜索他的尸体以找到灵魂石。';
UPDATE `quest_template_locale` SET `LogDescription`='对贝萨泽尔和玛佐戈尔使用无尽影响之眼，汲取他们的力量，然后给予致命一击。'
WHERE `ID`=96003 AND `locale`='zhCN' AND `LogDescription`='对Bethra''zel和玛佐戈尔使用无尽影响之眼，汲取他们的力量，然后给予致命一击。';
UPDATE `quest_objectives_locale` SET `Description`='击杀贝萨泽尔'
WHERE `ID`=471800 AND `locale`='zhCN' AND `Description`='击杀Bethra''zel';

COMMIT;
