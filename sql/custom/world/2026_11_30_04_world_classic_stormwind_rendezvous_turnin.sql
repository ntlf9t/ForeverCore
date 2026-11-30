-- Stormwind Rendezvous is completed at Squire Rowe, while Reginald Windsor is
-- a temporary, event-controlled summon. Give Rowe a stable fallback turn-in so
-- a failed or reloaded Windsor event cannot strand a completed quest.

UPDATE `creature_template`
SET `npcflag` = `npcflag` | 2
WHERE `entry` = 17804;

DELETE FROM `creature_questender`
WHERE `id` = 17804 AND `quest` = 6402;

INSERT INTO `creature_questender` (`id`, `quest`, `VerifiedBuild`) VALUES
(17804, 6402, 0);
