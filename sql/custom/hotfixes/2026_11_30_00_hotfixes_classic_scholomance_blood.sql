-- Quest 5384 (Kirtonos the Herald) provides item 13523 (Blood of Innocents).
-- The 70532 client has it in Item.db2, but the missing ItemSparse row made it an
-- invalid item and prevented the quest item from reaching the player's bags.
DROP TEMPORARY TABLE IF EXISTS `tmp_blood_of_innocents`;
CREATE TEMPORARY TABLE `tmp_blood_of_innocents` LIKE `item_sparse`;
INSERT INTO `tmp_blood_of_innocents`
SELECT * FROM `item_sparse` WHERE `ID` = 13544;

UPDATE `tmp_blood_of_innocents` SET
    `ID` = 13523,
    `Description` = '',
    `Display` = 'Blood of Innocents',
    `BagFamily` = 0,
    `StartQuestID` = 0,
    `Stackable` = 1,
    `MaxCount` = 1,
    `Flags2` = 24580,
    `ItemLevel` = 60,
    `Material` = 3,
    `Bonding` = 1,
    `InventoryType` = 0,
    `OverallQualityID` = 1,
    `VerifiedBuild` = 71139;

DELETE FROM `item_sparse` WHERE `ID` = 13523;
INSERT INTO `item_sparse` SELECT * FROM `tmp_blood_of_innocents`;
DROP TEMPORARY TABLE `tmp_blood_of_innocents`;

DELETE FROM `item_sparse_locale` WHERE `ID` = 13523 AND `locale` = 'zhCN';
INSERT INTO `item_sparse_locale`
    (`ID`, `locale`, `Description_lang`, `Display3_lang`, `Display2_lang`, `Display1_lang`, `Display_lang`, `VerifiedBuild`)
VALUES
    (13523, 'zhCN', '', '', '', '', '无辜者之血', 71139);

DELETE FROM `hotfix_data` WHERE `TableHash` = 2442913102 AND `RecordId` = 13523;
INSERT INTO `hotfix_data`
    (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`)
VALUES
    (2026113000, 4294645896, 2442913102, 13523, 1, 71139);
