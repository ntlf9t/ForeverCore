-- Community translations for visible creatures in the wider Hyjal area.
-- Preserve existing localized names and titles.
INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`VerifiedBuild`) VALUES
(248419,'zhCN','米尔特',0),
(249974,'zhCN','伤痕累累的钢喙',0),
(258380,'zhCN','凯蒂尔·燧凿',0),
(258908,'zhCN','诺鲁',0),
(264333,'zhCN','恐怖之根',0),
(264473,'zhCN','高羽离群者',0),
(265962,'zhCN','逃脱的绵羊',0),
(267125,'zhCN','剥肉掠食者',0),
(268044,'zhCN','洛伦·鸦锁',0),
(274258,'zhCN','深痕蛮兵',0),
(274965,'zhCN','长者荒野联盟守卫',0)
ON DUPLICATE KEY UPDATE `Name`=IF(`Name` IS NULL OR `Name`='',VALUES(`Name`),`Name`);
