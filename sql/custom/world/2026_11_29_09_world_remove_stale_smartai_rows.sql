-- Remove SmartAI actions whose source creatures/game event no longer exist.
DELETE FROM `smart_scripts`
WHERE (`entryorguid`, `source_type`, `id`) IN (
    (36217, 0, 1),
    (36405, 0, 4),
    (36409, 0, 3),
    (36666, 0, 3)
);

DELETE FROM `smart_scripts`
WHERE `entryorguid` = 34051 AND `source_type` = 3;
