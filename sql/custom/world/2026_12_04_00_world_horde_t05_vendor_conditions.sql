-- T0.5 pieces must not be available before the class-specific final quest has
-- been completed. Both 16012 and the retained Forever entry 230317 contain
-- the same stock, so guard both until the duplicate inventory is removed.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 23
  AND `SourceGroup` IN (16012, 230317)
  AND `SourceEntry` BETWEEN 226772 AND 227024;

INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`ConditionStringValue1`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`)
SELECT 23, `npc_vendor`.`entry`, `npc_vendor`.`item`, 0, `final_quest`.`ElseGroup`, 8, 0,
       `final_quest`.`QuestId`, 0, 0, '', 0, 0, 0, '',
       CONCAT('Mokvar T0.5 ', `npc_vendor`.`item`, ' requires quest ', `final_quest`.`QuestId`)
FROM `npc_vendor`
JOIN
(
    SELECT 226772 AS `MinItem`, 226804 AS `MaxItem`, 0 AS `ElseGroup`, 9007 AS `QuestId`
    UNION ALL SELECT 226825, 226832, 0, 9010
    UNION ALL SELECT 226857, 226872, 0, 9013
    UNION ALL SELECT 226857, 226872, 1, 84202
    UNION ALL SELECT 226857, 226872, 2, 84210
    UNION ALL SELECT 226881, 226888, 0, 9008
    UNION ALL SELECT 226881, 226888, 1, 84204
    UNION ALL SELECT 226905, 226912, 0, 9012
    UNION ALL SELECT 226929, 226936, 0, 9014
    UNION ALL SELECT 226945, 226960, 0, 9009
    UNION ALL SELECT 226969, 226992, 0, 10499
    UNION ALL SELECT 226969, 226992, 1, 97414
    UNION ALL SELECT 227001, 227024, 0, 9011
    UNION ALL SELECT 227001, 227024, 1, 84208
) AS `final_quest`
  ON `npc_vendor`.`item` BETWEEN `final_quest`.`MinItem` AND `final_quest`.`MaxItem`
WHERE `npc_vendor`.`entry` IN (16012, 230317)
  AND `npc_vendor`.`type` = 1;
