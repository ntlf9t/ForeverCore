-- DisplayID 24993 was removed from the current Classic client DB2 files.
-- DisplayID 828 is an existing classic ghoul model with matching combat dimensions.
UPDATE `creature_template_model`
SET `CreatureDisplayID` = 828, `VerifiedBuild` = 70399
WHERE `CreatureID` = 16141 AND `Idx` = 0 AND `CreatureDisplayID` = 24993;
