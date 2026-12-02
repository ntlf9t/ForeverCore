-- Extend the standard Paladin/Priest creation loadouts as a client-compatible
-- fallback for Tauren and Skyborne, while retaining dedicated loadouts.
DELETE FROM `character_loadout` WHERE `ID` IN (1558, 1560) AND `VerifiedBuild` = 70959;
INSERT INTO `character_loadout`
    (`ID`, `ChrClassID`, `Purpose`, `ItemContext`, `Field_1_60_1_69876_003`,
     `RaceMask1`, `RaceMask2`, `VerifiedBuild`)
VALUES
(1558, 2, 9, 75, 0, 33, 3, 70959),
(1560, 5, 9, 75, 0, 1, 3, 70959);

-- The dedicated 30000-30004 rows duplicated the standard Paladin/Priest
-- equipment when the race was already added to these native loadouts.
DELETE FROM `character_loadout` WHERE `ID` BETWEEN 30000 AND 30004;
DELETE FROM `character_loadout_item` WHERE `CharacterLoadoutID` BETWEEN 30000 AND 30004;
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 26140100 AND 26140141;

DELETE FROM `hotfix_data` WHERE `Id` IN (26140210, 26140211);
INSERT INTO `hotfix_data`
    (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`)
VALUES
(26140210, 1400000210, 3758770171, 1558, 1, 70959),
(26140211, 1400000211, 3758770171, 1560, 1, 70959);
