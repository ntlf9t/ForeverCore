-- Grant sword weapon skill lines directly at creation for Skyborne Paladins.
-- This is independent of the StartAllSpells setting.
DELETE FROM `skill_race_class_info` WHERE `ID` IN (994100, 994101);
INSERT INTO `skill_race_class_info`
    (`ID`, `SkillID`, `ClassMask`, `Flags`, `Availability`, `MinLevel`,
     `SkillTierID`, `RaceMask1`, `RaceMask2`, `VerifiedBuild`)
VALUES
(994100, 43, 2, 0, 1, 0, 0, 0, 3, 70959),
(994101, 55, 2, 0, 1, 0, 0, 0, 3, 70959);

DELETE FROM `hotfix_data` WHERE `Id` IN (26140200, 26140201);
INSERT INTO `hotfix_data`
    (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`)
VALUES
(26140200, 1400000200, 112059424, 994100, 1, 70959),
(26140201, 1400000201, 112059424, 994101, 1, 70959);
