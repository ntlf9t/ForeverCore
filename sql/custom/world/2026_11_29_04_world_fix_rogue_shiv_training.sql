-- 424799 Shiv: the Classic 1.60 client defines it at level 1 and its strike
-- script is already present, but no trainer or linked-learn row exposes it.
DELETE FROM `trainer_spell` WHERE `TrainerId` IN (25, 26) AND `SpellId` = 424799;
INSERT INTO `trainer_spell`
(`TrainerId`, `SpellId`, `MoneyCost`, `ReqSkillLine`, `ReqSkillRank`, `ReqAbility1`, `ReqAbility2`, `ReqAbility3`, `ReqLevel`, `VerifiedBuild`)
VALUES
(25, 424799, 10, 0, 0, 0, 0, 0, 1, 0),
(26, 424799, 10, 0, 0, 0, 0, 0, 1, 0);

-- Stealth is the level-one rogue spell, so link Shiv to it for automatic
-- learning on new and freshly generated rogues.
DELETE FROM `spell_learn_spell` WHERE `entry` = 1784 AND `SpellID` = 424799;
INSERT INTO `spell_learn_spell` (`entry`, `SpellID`, `Active`) VALUES (1784, 424799, 1);
