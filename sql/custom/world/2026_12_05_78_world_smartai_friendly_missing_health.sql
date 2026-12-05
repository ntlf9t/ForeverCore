-- Requires a worldserver supporting SMART_EVENT_FRIENDLY_HEALTH_MISSING (92).
-- Preserve the existing inferred threshold, range, cooldowns and spell IDs.
UPDATE `smart_scripts`
SET `event_type`=92
WHERE `source_type`=0 AND `event_type`=14 AND `event_param1`=1500 AND `event_param2`=40
  AND `event_param3`=8000 AND `event_param4`=12000 AND `event_param5`=0
  AND `action_type`=11 AND `target_type`=7
  AND ((`entryorguid`=255262 AND `id`=0 AND `action_param1`=1283680)
    OR (`entryorguid` IN (258508,258516,277474) AND `id`=1 AND `action_param1`=1283422)
    OR (`entryorguid`=260096 AND `id`=0 AND `action_param1`=1282611)
    OR (`entryorguid`=260353 AND `id`=0 AND `action_param1`=1283680));
