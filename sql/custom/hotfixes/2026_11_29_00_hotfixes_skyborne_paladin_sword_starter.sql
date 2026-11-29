-- Replace the mace in both Skyborne Paladin starting loadouts with a worn shortsword.
DELETE FROM `character_loadout_item`
WHERE `ID` IN (9800011, 9800018) AND `VerifiedBuild` = 70959;
INSERT INTO `character_loadout_item`
    (`ID`, `CharacterLoadoutID`, `ItemID`, `VerifiedBuild`)
VALUES
(9800011, 30001, 25, 70959),
(9800018, 30002, 25, 70959);

DELETE FROM `hotfix_data` WHERE `Id` IN (26140116, 26140123);
INSERT INTO `hotfix_data`
    (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`)
VALUES
(26140116, 1400000116, 1707318183, 9800011, 1, 70959),
(26140123, 1400000123, 1707318183, 9800018, 1, 70959);
