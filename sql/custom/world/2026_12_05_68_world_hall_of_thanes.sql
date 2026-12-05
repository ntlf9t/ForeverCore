-- MapDifficulty (71139): 3065 supports 1 and 201. Share the existing layout,
-- including the boss doors and shortcut switch; the outdoor portal stays on difficulty 0.
UPDATE `creature` SET `spawnDifficulties`='1,201' WHERE `map`=3065 AND `spawnDifficulties`='1';
UPDATE `gameobject` SET `spawnDifficulties`='1,201' WHERE `map`=3065 AND `spawnDifficulties`='1';
UPDATE `areatrigger` SET `SpawnDifficulties`='1,201' WHERE `SpawnId`=8 AND `MapId`=3065 AND `SpawnDifficulties`='1';

-- Combust selects a random player in combat, not a pet on the threat list.
UPDATE `smart_scripts` SET `target_param2`=1 WHERE `entryorguid`=261316 AND `source_type`=0 AND `id`=1 AND `action_param1`=1293228 AND `target_type`=5;

-- JustSummoned on the summoner runs before IsSummonedBy on the assistant.
-- Pass the current victim to that particular summon instead of searching for a player at range zero.
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_param1`,`action_type`,`action_param1`,`target_type`,`comment`) VALUES
(263438,0,2,3,17,263467,64,1,2,'Dark Iron Summoner - On assistant summoned - Store current victim'),
(263438,0,3,0,61,0,100,1,7,'Dark Iron Summoner - Linked - Pass victim to summoned assistant')
ON DUPLICATE KEY UPDATE `link`=VALUES(`link`),`event_type`=VALUES(`event_type`),`event_param1`=VALUES(`event_param1`),`action_type`=VALUES(`action_type`),`action_param1`=VALUES(`action_param1`),`target_type`=VALUES(`target_type`),`comment`=VALUES(`comment`);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`event_type`,`action_type`,`target_type`,`target_param1`,`comment`) VALUES
(263467,0,1,54,49,12,1,'Fiery Assistant - Just summoned - Attack summoner victim')
ON DUPLICATE KEY UPDATE `target_type`=VALUES(`target_type`),`target_param1`=VALUES(`target_param1`),`comment`=VALUES(`comment`);

INSERT INTO `trinity_string` (`entry`,`content_default`,`content_loc4`) VALUES
(20078,'The sound of heavy metal grinding upon stone echoes in the distance.','远处传来沉重的金属摩擦石面的声音，久久回荡。')
ON DUPLICATE KEY UPDATE `content_loc4`=VALUES(`content_loc4`);

INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`) VALUES
(261306,'zhCN','法德林·安威玛尔'),(261311,'zhCN','劫掠者'),(261316,'zhCN','玛格玛图斯'),(261319,'zhCN','杜根·挽锤'),
(263390,'zhCN','被折磨的幽魂'),(263396,'zhCN','黑铁劫掠者'),(263397,'zhCN','黑铁工程师'),(263438,'zhCN','黑铁召唤师'),
(263466,'zhCN','小型石魔像'),(263467,'zhCN','烈焰助手'),(263470,'zhCN','幼年血犬'),(263980,'zhCN','爆盐火药'),(265002,'zhCN','鬼魅随从')
ON DUPLICATE KEY UPDATE `Name`=IF(COALESCE(`Name`,'')='',VALUES(`Name`),`Name`);

INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`) VALUES
(261306,0,0,'zhCN','亵渎者！恶徒！滚出这里！'),(261306,1,0,'zhCN','我终于……可以……安息了。'),
(261311,0,0,'zhCN','战利品收取程序已启动。'),(261316,0,0,'zhCN','烈焰吞噬一切！'),
(261319,0,0,'zhCN','你们以为，就凭你们也能搅黄这场史上最大的劫案？'),(261319,1,0,'zhCN','就差……一点……我就得手了。')
ON DUPLICATE KEY UPDATE `Text`=IF(COALESCE(`Text`,'')='',VALUES(`Text`),`Text`);

INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`)
SELECT DISTINCT t.`entry`,'zhCN',CASE t.`name`
  WHEN 'Portcullis' THEN '闸门' WHEN 'Iron Door' THEN '铁门' WHEN 'Vault Door' THEN '宝库大门'
  WHEN 'Ancient Switch' THEN '古老的开关' WHEN 'Treaty of Understanding' THEN '谅解条约'
  WHEN 'Dwarven Heirloom' THEN '矮人传家宝' WHEN 'Dwarven Brazier' THEN '矮人火盆'
  WHEN 'Instance Portal' THEN '副本传送门' WHEN 'PlaqueBronze01' THEN '青铜铭牌'
  WHEN 'Faldrim Anvilmar, Thane of Ironforge' THEN '铁炉堡领主法德林·安威玛尔'
  WHEN 'Bael''gan Morogh' THEN '贝尔甘·莫罗' WHEN 'Aegrim Bronzebeard' THEN '艾格林·铜须'
  WHEN 'Furgus Algaz' THEN '弗格斯·奥加兹' WHEN 'Modimus Anvilmar' THEN '莫迪姆斯·安威玛尔'
  WHEN 'Hargran Thandol' THEN '哈尔格兰·萨多尔' WHEN 'Eimear Bronzebeard' THEN '艾梅尔·铜须'
  WHEN 'Madoran Bronzebeard' THEN '玛多兰·铜须' WHEN 'Muradin Bronzebeard' THEN '穆拉丁·铜须'
END AS `localizedName`
FROM `gameobject` g JOIN `gameobject_template` t ON t.`entry`=g.`id`
WHERE g.`map`=3065 HAVING `localizedName` IS NOT NULL
ON DUPLICATE KEY UPDATE `name`=IF(COALESCE(`gameobject_template_locale`.`name`,'')='',VALUES(`name`),`gameobject_template_locale`.`name`);
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`) VALUES (650720,'zhCN','集合石')
ON DUPLICATE KEY UPDATE `name`=IF(COALESCE(`name`,'')='',VALUES(`name`),`name`);
