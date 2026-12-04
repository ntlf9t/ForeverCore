-- Quest 90750 requires talking to the peasant. Gossip hello grants talk credit,
-- but the existing creature has no gossip or questgiver flag.
UPDATE `creature_template` t
SET t.`npcflag`=t.`npcflag` | 1
WHERE t.`entry`=251320 AND (t.`npcflag` & 1)=0
  AND EXISTS (SELECT 1 FROM `quest_objectives` o WHERE o.`QuestID`=90750 AND o.`Type`=3 AND o.`ObjectID`=t.`entry`);
