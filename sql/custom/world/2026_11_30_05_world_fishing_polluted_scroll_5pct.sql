-- 污染卷轴钓鱼掉率从 100% 测试值降到 5%
UPDATE `world`.`fishing_loot_template`
SET `Chance` = 5,
    `Comment` = '污染卷轴 5%'
WHERE `Item` = 9902010;
