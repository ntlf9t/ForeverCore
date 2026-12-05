-- Krol'dok combat log, build 71037: Efficient Games (https://efficient.games), CC BY 4.0.
-- Force Compliance is a source-area dummy; only Redridge Prisoners should receive the boss's order.
INSERT INTO `conditions`
    (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`ConditionTypeOrReference`,`ConditionValue1`,`ConditionValue2`,`Comment`)
SELECT 13,1,1280085,31,3,257900,'Force Compliance - target Redridge Prisoners'
WHERE NOT EXISTS (SELECT 1 FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=1
    AND `SourceEntry`=1280085 AND `SourceId`=0 AND `ElseGroup`=0 AND `ConditionTypeOrReference`=31
    AND `ConditionTarget`=0 AND `ConditionValue1`=3 AND `ConditionValue2`=257900 AND `NegativeCondition`=0);

-- Riding Wolves and Snarlfang cast different versions of Rend. Keep their timers and targets.
UPDATE `smart_scripts` SET `action_param1`=13443,`comment`='Riding Wolf - Rend (13443) on victim'
WHERE `source_type`=0 AND `entryorguid`=262065 AND `id`=0 AND `action_type`=11
  AND `action_param1`=13445 AND `target_type`=2;
