-- Baron Rivendare was running Aurius' surrender sequence on himself 10 seconds after aggro.
-- Keep the shared action list for Aurius (10917) and the Baron's separate encounter-state event.
DELETE FROM `smart_scripts`
WHERE `entryorguid` = 10440 AND `source_type` = 0 AND `id` = 0 AND `event_type` = 4
  AND `action_type` = 80 AND `action_param1` = 950001266 AND `target_type` = 1;
