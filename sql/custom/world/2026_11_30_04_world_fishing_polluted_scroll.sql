-- 钓鱼测试：所有现有钓鱼区域都有 100% 几率额外获得一张污染卷轴。
-- 测试通过后，把 Chance 改成 5 即可。
DELETE FROM `world`.`fishing_loot_template` WHERE `Item` = 9902010;

INSERT INTO `world`.`fishing_loot_template`
(`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT DISTINCT `Entry`, 0, 9902010, 100, 0, 1, 0, 1, 1, '污染卷轴 100% 测试'
FROM `world`.`fishing_loot_template`
WHERE `Item` <> 9902010;
