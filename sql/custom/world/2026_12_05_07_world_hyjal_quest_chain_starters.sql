-- Restore quest starters for the ring, SI:7, and Sawyer ledger chains.
-- The previous quests end at these NPCs; their dialogue identifies the next
-- delivery. PrevQuestID prevents the inferred continuations appearing early.
START TRANSACTION;

UPDATE `creature_template` SET `npcflag`=`npcflag`|2 WHERE `entry`=249234;
UPDATE `creature_template` SET `npcflag`=`npcflag`|2
WHERE `entry` IN (3187,249549,254915,255693,265866,267097,267158);

UPDATE `quest_template_addon` SET `PrevQuestID`=94832 WHERE `ID`=96077 AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=97001 WHERE `ID`=97006 AND `PrevQuestID`=0;
UPDATE `quest_template_addon` SET `PrevQuestID`=97006 WHERE `ID`=97007 AND `PrevQuestID`=0;

INSERT IGNORE INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES
(264521,96077,0),
(249234,96529,0),
(332,96676,0),
(4604,97006,0),
(10781,97007,0);

COMMIT;
