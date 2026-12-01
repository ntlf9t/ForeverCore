-- Personal phase used by lone-mode world clones.
-- It must stay personal: identical phase IDs with different owners cannot see each other.
REPLACE INTO `phase` (`ID`, `Flags`, `VerifiedBuild`)
VALUES (65000, 32, 70938);
