-- The expanded native CharacterLoadout rows grant Skyborne Paladin/Priest gear.
-- Remove the former server-side copy to avoid granting the same set twice.
DELETE FROM `playercreateinfo_item` WHERE `race` IN (95, 96) AND `class` IN (2, 5);
DELETE FROM `playercreateinfo_item` WHERE `race` = 6 AND `class` = 2;
