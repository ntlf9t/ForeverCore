-- Quest 79192: Stepping Stones.
-- Pocket Litter is the intended turn-in at the map marker, but its 0.5 scale and conditional-interaction flag make the
-- target easy to miss at the campsite. Keep the original object while making it usable and visibly sized.
UPDATE `gameobject_template`
SET `size` = 1.0
WHERE `entry` = 424005;

UPDATE `gameobject_template_addon`
SET `flags` = `flags` & ~0x00000004
WHERE `entry` = 424005;

-- Firepit 424082 is the visible, stable object 5 yd from the Pocket Litter spawn. Keep it as a fallback turn-in so
-- players can finish Stepping Stones even when the small litter model is obscured by terrain or foliage.
DELETE FROM `gameobject_questender`
WHERE `id` = 424082 AND `quest` = 79192;

INSERT INTO `gameobject_questender` (`id`, `quest`, `VerifiedBuild`)
VALUES (424082, 79192, 0);
