-- Stepping Stones (79192) has two faction-specific entry quests. The two quest
-- availability conditions are OR branches; keeping 79008 as PrevQuestID
-- adds a second mandatory prerequisite and blocks Horde players who completed
-- 79007.
-- Safe to run more than once.
UPDATE `quest_template_addon`
SET `PrevQuestID` = 0
WHERE `ID` = 79192
  AND `PrevQuestID` = 79008
  AND EXISTS (SELECT 1
              FROM `conditions` `c`
              WHERE `c`.`SourceTypeOrReferenceId` = 19
                AND `c`.`SourceGroup` = 0
                AND `c`.`SourceEntry` = 79192
                AND `c`.`SourceId` = 0
                AND `c`.`ElseGroup` = 0
                AND `c`.`ConditionTypeOrReference` = 8
                AND `c`.`ConditionValue1` = 79007)
  AND EXISTS (SELECT 1
              FROM `conditions` `c`
              WHERE `c`.`SourceTypeOrReferenceId` = 19
                AND `c`.`SourceGroup` = 0
                AND `c`.`SourceEntry` = 79192
                AND `c`.`SourceId` = 0
                AND `c`.`ElseGroup` = 1
                AND `c`.`ConditionTypeOrReference` = 8
                AND `c`.`ConditionValue1` = 79008);
