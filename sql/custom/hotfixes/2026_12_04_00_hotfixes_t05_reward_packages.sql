-- Forever's T0.5 choice rewards refer to item-loot package entries 227337-227404.
-- The world rows were imported, but the corresponding Item and ItemSparse hotfix
-- records were missing, so the server discarded all of these reward choices.
CREATE TEMPORARY TABLE `t05_reward_package_map` (
    `PackageID` int unsigned NOT NULL,
    `SourceItemID` int unsigned NOT NULL,
    PRIMARY KEY (`PackageID`)
) ENGINE=InnoDB;

INSERT INTO `t05_reward_package_map` (`PackageID`,`SourceItemID`) VALUES
(227337,226789),(227338,226772),(227339,226797),(227340,226780),
(227341,226883),(227343,226978),(227344,226971),(227345,226986),
(227346,226948),(227347,226954),(227348,226828),(227350,227010),
(227351,227006),(227352,227018),(227354,226905),(227356,226866),
(227357,226861),(227359,226790),(227360,226774),(227361,226798),
(227365,226781),(227366,226881),(227368,226979),(227369,226969),
(227370,226987),(227371,226946),(227372,226955),(227373,226826),
(227375,227011),(227376,227003),(227377,227019),(227379,226908),
(227381,226867),(227382,226857),(227383,226792),(227384,226773),
(227385,226801),(227387,226783),(227388,226886),(227390,226981),
(227391,226973),(227392,226989),(227393,226945),(227394,226957),
(227395,226825),(227397,227013),(227398,227002),(227399,227021),
(227401,226906),(227403,226869),(227404,226860);

DELETE FROM `item`
WHERE `ID` IN (SELECT `PackageID` FROM `t05_reward_package_map`);
DELETE FROM `item_sparse`
WHERE `ID` IN (SELECT `PackageID` FROM `t05_reward_package_map`);
DELETE FROM `item_search_name`
WHERE `ID` IN (SELECT `PackageID` FROM `t05_reward_package_map`);
DELETE FROM `hotfix_data`
WHERE (`TableHash` IN (1344507586,2442913102,428746933)
       AND `RecordId` IN (SELECT `PackageID` FROM `t05_reward_package_map`));

CREATE TEMPORARY TABLE `t05_reward_item` LIKE `item`;
INSERT INTO `t05_reward_item`
SELECT `item`.*
FROM `item`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `item`.`ID`;
UPDATE `t05_reward_item`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `t05_reward_item`.`ID`
SET `t05_reward_item`.`ID` = `t05_reward_package_map`.`PackageID`,
    `t05_reward_item`.`ClassID` = 15,
    `t05_reward_item`.`SubclassID` = 0,
    `t05_reward_item`.`InventoryType` = 0,
    `t05_reward_item`.`SheatheType` = 0,
    `t05_reward_item`.`ItemSquishEraID` = 0,
    `t05_reward_item`.`VerifiedBuild` = 71038;
INSERT INTO `item` SELECT * FROM `t05_reward_item`;

CREATE TEMPORARY TABLE `t05_reward_item_sparse` LIKE `item_sparse`;
INSERT INTO `t05_reward_item_sparse`
SELECT `item_sparse`.*
FROM `item_sparse`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `item_sparse`.`ID`;
UPDATE `t05_reward_item_sparse`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `t05_reward_item_sparse`.`ID`
SET `t05_reward_item_sparse`.`ID` = `t05_reward_package_map`.`PackageID`,
    `t05_reward_item_sparse`.`Display` = CONCAT(`t05_reward_item_sparse`.`Display`, ' T0.5 Set'),
    `t05_reward_item_sparse`.`Stackable` = 1,
    `t05_reward_item_sparse`.`MaxCount` = 0,
    `t05_reward_item_sparse`.`SellPrice` = 0,
    `t05_reward_item_sparse`.`BuyPrice` = 0,
    `t05_reward_item_sparse`.`Flags1` = 4,
    `t05_reward_item_sparse`.`Flags2` = 24580,
    `t05_reward_item_sparse`.`Flags3` = 131072,
    `t05_reward_item_sparse`.`Flags4` = 0,
    `t05_reward_item_sparse`.`Flags5` = 0,
    `t05_reward_item_sparse`.`ContentTuningID` = 0,
    `t05_reward_item_sparse`.`ItemSquishEraID` = 0,
    `t05_reward_item_sparse`.`ItemSet` = 0,
    `t05_reward_item_sparse`.`LockID` = 0,
    `t05_reward_item_sparse`.`RequiredLevel` = 0,
    `t05_reward_item_sparse`.`Material` = 1,
    `t05_reward_item_sparse`.`Bonding` = 1,
    `t05_reward_item_sparse`.`ContainerSlots` = 0,
    `t05_reward_item_sparse`.`InventoryType` = 0,
    `t05_reward_item_sparse`.`VerifiedBuild` = 71038;
INSERT INTO `item_sparse` SELECT * FROM `t05_reward_item_sparse`;

CREATE TEMPORARY TABLE `t05_reward_item_search` LIKE `item_search_name`;
INSERT INTO `t05_reward_item_search`
SELECT `item_search_name`.*
FROM `item_search_name`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `item_search_name`.`ID`;
UPDATE `t05_reward_item_search`
JOIN `t05_reward_package_map` ON `t05_reward_package_map`.`SourceItemID` = `t05_reward_item_search`.`ID`
SET `t05_reward_item_search`.`ID` = `t05_reward_package_map`.`PackageID`,
    `t05_reward_item_search`.`Display` = CONCAT(`t05_reward_item_search`.`Display`, ' T0.5 Set'),
    `t05_reward_item_search`.`ItemLevel` = 60,
    `t05_reward_item_search`.`Flags1` = 4,
    `t05_reward_item_search`.`Flags2` = 24580,
    `t05_reward_item_search`.`Flags3` = 131072,
    `t05_reward_item_search`.`Flags4` = 0,
    `t05_reward_item_search`.`Flags5` = 0,
    `t05_reward_item_search`.`VerifiedBuild` = 71038;
INSERT INTO `item_search_name` SELECT * FROM `t05_reward_item_search`;

INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`)
SELECT 2100000000 + `row_number`, 2100000000 + `row_number`, `TableHash`, `PackageID`, 1, 71038
FROM (
    SELECT @t05_row := @t05_row + 1 AS `row_number`, `hashes`.`TableHash`, `t05_reward_package_map`.`PackageID`
    FROM (SELECT @t05_row := 0) `counter`
    CROSS JOIN `t05_reward_package_map`
    CROSS JOIN (SELECT 1344507586 AS `TableHash` UNION ALL SELECT 2442913102 UNION ALL SELECT 428746933) `hashes`
    ORDER BY `t05_reward_package_map`.`PackageID`, `hashes`.`TableHash`
) `new_hotfixes`;

DROP TEMPORARY TABLE `t05_reward_item_search`;
DROP TEMPORARY TABLE `t05_reward_item_sparse`;
DROP TEMPORARY TABLE `t05_reward_item`;
DROP TEMPORARY TABLE `t05_reward_package_map`;
