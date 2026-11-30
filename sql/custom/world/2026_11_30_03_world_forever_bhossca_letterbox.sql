-- The Eye of Bhossca: the Personal Letterbox is the player's next chest after
-- the Scryer's Key. Display 259 is already used by visible Scarlet Monastery
-- chests, and 18.700 is the client mmap ground at this wall-side position.

UPDATE `gameobject_template`
SET `displayId` = 259
WHERE `entry` = 412759;

UPDATE `gameobject`
SET `position_z` = 18.700
WHERE `guid` = 47501152
  AND `id` = 412759
  AND `map` = 189;
