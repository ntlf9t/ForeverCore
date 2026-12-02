-- Classic Scarlet Monastery: Mograine's fake-death sequence must clear his
-- own combat auras, not every aura on the current victim (including equipment
-- enchants and class buffs).
UPDATE `smart_scripts`
SET `target_type` = 1
WHERE `entryorguid` = 3976
  AND `source_type` = 0
  AND `id` = 14
  AND `action_type` = 28
  AND `action_param1` = 0
  AND `target_type` = 2;
