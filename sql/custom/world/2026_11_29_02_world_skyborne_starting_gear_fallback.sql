-- Server-side starting gear fallback for Skyborne Paladins and Priests.
-- The hotfix loadouts control the character-creation preview; these rows ensure
-- the same equipment is granted when the character is actually created.
DELETE FROM `playercreateinfo_item` WHERE `race` IN (95, 96) AND `class` IN (2, 5);
INSERT INTO `playercreateinfo_item` (`race`, `class`, `itemid`, `amount`) VALUES
(95,2,45,1),(95,2,43,1),(95,2,44,1),(95,2,25,1),(95,2,159,5),(95,2,2070,1),(95,2,6948,1),
(96,2,45,1),(96,2,43,1),(96,2,44,1),(96,2,25,1),(96,2,159,5),(96,2,2070,1),(96,2,6948,1),
(95,5,6098,1),(95,5,52,1),(95,5,53,1),(95,5,51,1),(95,5,36,1),(95,5,159,5),(95,5,2070,1),(95,5,6948,1),
(96,5,6098,1),(96,5,52,1),(96,5,53,1),(96,5,51,1),(96,5,36,1),(96,5,159,5),(96,5,2070,1),(96,5,6948,1);

DELETE FROM `playercreateinfo_item` WHERE `race` = 6 AND `class` = 2;
INSERT INTO `playercreateinfo_item` (`race`, `class`, `itemid`, `amount`) VALUES
(6,2,45,1),(6,2,43,1),(6,2,44,1),(6,2,2361,1),(6,2,159,5),(6,2,2070,1),(6,2,6948,1);
