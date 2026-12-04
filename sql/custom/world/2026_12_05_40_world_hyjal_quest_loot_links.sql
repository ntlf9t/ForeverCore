-- These spawned quest enemies already have loot tables, but their default
-- difficulty has LootID=0, so kills never use those tables.
UPDATE `creature_template_difficulty` d
SET d.`LootID`=d.`Entry`
WHERE d.`DifficultyID`=0 AND d.`LootID`=0
  AND ((d.`Entry`=249229 AND EXISTS
        (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry`=249229 AND l.`Item`=274949 AND l.`ItemType`=0))
    OR (d.`Entry`=249247 AND EXISTS
        (SELECT 1 FROM `creature_loot_template` l WHERE l.`Entry`=249247 AND l.`Item`=272973 AND l.`ItemType`=0)));
