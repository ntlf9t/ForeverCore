-- 71139 removed the legacy skunk and Ghamoo-Raja display records. Keep the
-- creatures, but use valid 71139 displays of the same creature archetypes.
UPDATE `creature_template_model`
SET `CreatureDisplayID` = 144358, `DisplayScale` = 1, `VerifiedBuild` = 71139
WHERE `CreatureID` = 249845 AND `CreatureDisplayID` IN (16633, 113180);

UPDATE `creature_template_model`
SET `CreatureDisplayID` = 5027, `DisplayScale` = 1, `VerifiedBuild` = 71139
WHERE `CreatureID` = 221334 AND `CreatureDisplayID` = 17654;

-- These 71139 displays exist in the server DB2 stores, but their collision
-- metadata was never copied into the world database. Values for each model
-- are taken from same-model/same-scale display records; Tree Branch uses the
-- size of its invisible interaction model.
INSERT INTO `creature_model_info`
    (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`)
VALUES
    (137433, 1.25901, 1.3, 0, 71139),
    (146374, 0.35, 1.5, 0, 71139),
    (136876, 1.46051, 3.0, 0, 71139),
    (144486, 0.5, 1.0, 0, 71139),
    (138224, 0.25, 0.5, 0, 71139),
    (131637, 3.641, 2.5, 0, 71139)
ON DUPLICATE KEY UPDATE
    `BoundingRadius` = VALUES(`BoundingRadius`),
    `CombatReach` = VALUES(`CombatReach`),
    `DisplayID_Other_Gender` = VALUES(`DisplayID_Other_Gender`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

-- This core intentionally derives dungeon bosses from InstanceScript/BossAI.
UPDATE `creature_template`
SET `flags_extra` = `flags_extra` & ~0x10000000
WHERE `entry` = 10440 AND (`flags_extra` & 0x10000000);
