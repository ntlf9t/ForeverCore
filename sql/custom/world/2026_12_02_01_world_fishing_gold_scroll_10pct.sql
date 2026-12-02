-- 钓鱼掉落金蛋卷轴：5% -> 10%
UPDATE `world`.`fishing_loot_template`
SET `Chance` = 10,
    `Comment` = '金蛋卷轴 10%'
WHERE `Item` = 9902010;
