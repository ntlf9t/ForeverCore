-- Revert the trainer_spell rows imported by the 2026-12-03 Forever Tracker migration.
-- Only these 17 build 71139 rows on trainer 293 came from that import; its other
-- build 71139 rows came from another migration and must be preserved.
DELETE FROM `trainer_spell`
WHERE `VerifiedBuild` = 71139
  AND (`TrainerId` <> 293
    OR (`TrainerId` = 293 AND `SpellId` IN
      (9787, 9788, 17039, 17040, 17041, 429348, 446179, 446188, 446191,
       1223787, 1223789, 1223791, 1240944, 1240955, 1240966, 1240979, 1277780)));
