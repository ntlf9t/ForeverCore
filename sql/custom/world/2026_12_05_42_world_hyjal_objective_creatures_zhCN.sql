-- Community translations for visible objective creatures and their credit
-- equivalents. Preserve existing names and titles.
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES
(255685,'zhCN','至日',0),
(255691,'zhCN','幽灵冰霜巨龙',0),
(255773,'zhCN','布里',0),
(259876,'zhCN','死木死亡秘法师',0),
(260674,'zhCN','维罕·夺爪',0),
(262049,'zhCN','牡鹿之魂',0),
(263426,'zhCN','虚弱的玛佐戈尔',0),
(263427,'zhCN','虚弱的贝萨泽尔',0),
(265026,'zhCN','暗沼元素',0),
(267439,'zhCN','末日守卫扎库尔',0)
ON DUPLICATE KEY UPDATE `Name`=IF(`Name` IS NULL OR `Name`='',VALUES(`Name`),`Name`);

UPDATE `quest_objectives_locale` SET `Description`='找到至日'
WHERE `ID`=466998 AND `locale`='zhCN' AND `Description`='找到Solstice';
UPDATE `quest_objectives_locale` SET `Description`='找到布里'
WHERE `ID`=467061 AND `locale`='zhCN' AND `Description`='找到Brie';
