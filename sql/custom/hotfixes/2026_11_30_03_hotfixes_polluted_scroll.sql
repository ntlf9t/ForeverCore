-- 污染卷轴：对选中的怪物强制变成蓝蛋。
-- 物品数据以 1199 为基础复制，避免手写 item_sparse 的几十个字段。
-- 使用 8690 作为物品使用入口；实际效果由 ItemScript item_polluted_scroll 接管。

DROP TEMPORARY TABLE IF EXISTS tmp_polluted_item;
CREATE TEMPORARY TABLE tmp_polluted_item AS
SELECT * FROM `hotfixes`.`item` WHERE `ID` = 1199;
UPDATE tmp_polluted_item
SET `ID` = 9902010,
    `ClassID` = 0,
    `SubclassID` = 0,
    `Material` = 0,
    `InventoryType` = 0,
    `SheatheType` = 0,
    `IconFileDataID` = 134939,
    `VerifiedBuild` = 70938;
INSERT IGNORE INTO `hotfixes`.`item` SELECT * FROM tmp_polluted_item;
DROP TEMPORARY TABLE tmp_polluted_item;

DROP TEMPORARY TABLE IF EXISTS tmp_polluted_sparse;
CREATE TEMPORARY TABLE tmp_polluted_sparse AS
SELECT * FROM `hotfixes`.`item_sparse` WHERE `ID` = 1199;
UPDATE tmp_polluted_sparse
SET `ID` = 9902010,
    `Display` = '金蛋卷轴',
    `Description` = '对选中的怪物使用，保留原有随机词条并追加金蛋状态。',
    `OverallQualityID` = 3,
    `ItemLevel` = 1,
    `RequiredLevel` = 0,
    `Stackable` = 1,
    `MaxCount` = 0,
    `VerifiedBuild` = 70938;
INSERT IGNORE INTO `hotfixes`.`item_sparse` SELECT * FROM tmp_polluted_sparse;
DROP TEMPORARY TABLE tmp_polluted_sparse;

UPDATE `hotfixes`.`item_sparse`
SET `Display` = '金蛋卷轴',
    `Description` = '对选中的怪物使用，保留原有随机词条并追加金蛋状态。'
WHERE `ID` = 9902010;

DELETE FROM `hotfixes`.`item_sparse_locale` WHERE `ID` = 9902010 AND `locale` = 'zhCN';
INSERT IGNORE INTO `hotfixes`.`item_sparse_locale`
(`ID`,`locale`,`Description_lang`,`Display3_lang`,`Display2_lang`,`Display1_lang`,`Display_lang`,`VerifiedBuild`)
VALUES (9902010, 'zhCN', '对选中的怪物使用，保留原有随机词条并追加金蛋状态。', '', '', '', '金蛋卷轴', 70938);

DELETE FROM `hotfixes`.`item_search_name` WHERE `ID` = 9902010;
INSERT IGNORE INTO `hotfixes`.`item_search_name`
(`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,
 `RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,
 `Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`)
VALUES (9902010,'金蛋卷轴',3,0,0,0,-1,0,0,0,0,1,0,0,0,0,0,-1,-1,70938);

UPDATE `hotfixes`.`item_search_name`
SET `Display` = '金蛋卷轴'
WHERE `ID` = 9902010;

DELETE FROM `hotfixes`.`item_effect` WHERE `ID` = 9902011;
INSERT IGNORE INTO `hotfixes`.`item_effect`
(`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,
 `SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`)
VALUES (9902011,0,0,1,0,0,0,8690,0,0,70938);

DELETE FROM `hotfixes`.`item_x_item_effect` WHERE `ID` = 9902011;
INSERT IGNORE INTO `hotfixes`.`item_x_item_effect`
(`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`)
VALUES (9902011,9902011,9902010,70938);

DELETE FROM `hotfixes`.`hotfix_data` WHERE `RecordId` = 9902010 AND `TableHash` IN (986198281,1344507586,2442913102);
DELETE FROM `hotfixes`.`hotfix_data` WHERE `RecordId` = 9902011 AND `TableHash` IN (1073915313,13330255);
INSERT IGNORE INTO `hotfixes`.`hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(26160000,1400030000,986198281,9902010,1,70938),
(26160001,1400030001,1344507586,9902010,1,70938),
(26160002,1400030002,2442913102,9902010,1,70938),
(26160003,1400030003,1073915313,9902011,1,70938),
(26160004,1400030004,13330255,9902011,1,70938);

DELETE FROM `world`.`item_script_names` WHERE `Id` = 9902010;
INSERT IGNORE INTO `world`.`item_script_names` (`Id`,`ScriptName`) VALUES
(9902010,'item_polluted_scroll');
