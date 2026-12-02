-- 洗练权重调整：基础属性略微提高，百分比属性略微降低。
-- 基础属性：力量/敏捷/智力/精神/耐力/攻击强度
UPDATE `world`.`item_score_enchant`
SET `weight` = 14
WHERE `kind` IN (3, 4, 5, 6, 38, 39);

-- 耐力基础属性更高一点
UPDATE `world`.`item_score_enchant`
SET `weight` = 17
WHERE `kind` = 7;

-- 百分比力量/敏捷/智力/精神/物理伤害/法术伤害
UPDATE `world`.`item_score_enchant`
SET `weight` = 6
WHERE `kind` IN (207, 208, 210, 211, 214, 215);

-- 百分比耐力
UPDATE `world`.`item_score_enchant`
SET `weight` = 7
WHERE `kind` = 209;

-- 百分比攻击强度
UPDATE `world`.`item_score_enchant`
SET `weight` = 6
WHERE `kind` = 212;

-- 百分比远程攻击强度
UPDATE `world`.`item_score_enchant`
SET `weight` = 4
WHERE `kind` = 213;
