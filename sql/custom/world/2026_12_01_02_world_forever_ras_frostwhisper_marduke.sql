-- Quest 5466: The Lich, Ras Frostwhisper.
-- Magistrate Marduke spawns at the Questie marker, but Shroud of Death (10848) changes this quest giver into a
-- ghost-visibility object. That leaves the map marker while living players cannot see or interact with him.
UPDATE `creature_template_addon`
SET `auras` = TRIM(REPLACE(CONCAT(' ', REPLACE(`auras`, ' ', '  '), ' '), ' 10848 ', ' '))
WHERE `entry` = 11286 AND `auras` IS NOT NULL;
