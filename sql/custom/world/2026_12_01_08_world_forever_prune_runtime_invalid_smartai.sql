-- Remove SmartAI actions that the runtime skips because the referenced client data is absent.
DELETE FROM `smart_scripts` WHERE `action_type`=44 AND `action_param1` IN (170,175,177);
DELETE FROM `smart_scripts` WHERE `action_type`=16 AND `action_param1`=371;
DELETE FROM `smart_scripts`
WHERE (`entryorguid`,`source_type`,`id`) IN (
    (24539,0,14),
    (31428,0,5),
    (37828,0,3)
);

-- These aura conditions were skipped by ConditionMgr because the client has no spell record.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId`=22
  AND `ConditionTypeOrReference`=1
  AND `ConditionValue1` IN (37642,48064);
