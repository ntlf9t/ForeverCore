-- Emberstrife's Dominion of Soul charm exposes creature_template_spell on the
-- possess bar. Flames of the Black Flight was lost during the legacy spellN
-- conversion, so the Unforged Seal of Ascension could never be transformed.
DELETE FROM `creature_template_spell` WHERE `CreatureID` = 10321;
INSERT INTO `creature_template_spell` (`CreatureID`, `Index`, `Spell`, `VerifiedBuild`) VALUES
(10321, 3, 16054, 0),
(10321, 4, 9573, 0),
(10321, 5, 8269, 0),
(10321, 6, 40504, 0);
