-- These requirements reference achievements that are absent from the Forever
-- client data. Removing the stale retail requirements leaves the races intact
-- and prevents ObjectMgr from rejecting every row at startup.
DELETE FROM `race_unlock_requirement`
WHERE `raceID` IN (27, 28, 29, 30, 31, 32, 34, 35, 36, 37, 84, 85, 86, 91);
