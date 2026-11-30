-- The Manor, Ravenholdt (6681) was only offered by Carolyn Ward's hidden
-- "Take the letter" gossip script. Bind the quest to her as a normal class
-- quest as well so level 24+ rogues see it in the quest menu.

DELETE FROM `creature_queststarter`
WHERE `id` = 4582 AND `quest` = 6681;

INSERT INTO `creature_queststarter` (`id`, `quest`, `VerifiedBuild`) VALUES
(4582, 6681, 0);
