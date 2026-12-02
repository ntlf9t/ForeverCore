-- Rotten Apple (19690) uses creature 11054 as the disguise source.
-- The retail Risen Rifleman display ids 34481-34484 are not present in the
-- Classic 1.60 client, so restore valid Crimson Guardsman variants for that
-- transform-only creature.
UPDATE `creature_template_model`
SET `CreatureDisplayID` = CASE `Idx`
    WHEN 0 THEN 10492
    WHEN 1 THEN 10494
    WHEN 2 THEN 10493
    WHEN 3 THEN 10495
END
WHERE `CreatureID` = 11054
  AND `Idx` BETWEEN 0 AND 3
  AND `CreatureDisplayID` IN (34481, 34482, 34483, 34484);
