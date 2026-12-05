-- 131831 is the Classic Glaive Thrower vehicle (model 16279), not the stationary doodad.
-- Retain the legacy vehicle's geometry; Ghansurok matches display 4269 (model 351, scale 1.6)
-- and Ve'han Talongrasp matches display 149026 (model 7369).
INSERT IGNORE INTO `creature_model_info`
    (`DisplayID`, `BoundingRadius`, `CombatReach`, `DisplayID_Other_Gender`, `VerifiedBuild`)
VALUES
    (131831, 0.381875, 1.25, 0, 0),
    (144968, 1.6, 2.4, 0, 0),
    (149297, 0.389, 1.5, 0, 0);

UPDATE `creature_template_model` SET `CreatureDisplayID` = 131831
WHERE `CreatureID` = 35419 AND `CreatureDisplayID` IN (0, 29642);

INSERT INTO `creature_template_model`
    (`CreatureID`, `Idx`, `CreatureDisplayID`, `DisplayScale`, `Probability`, `VerifiedBuild`)
SELECT `entry`, 0, 131831, 1, 1, 0 FROM `creature_template`
WHERE `entry` = 35419
  AND NOT EXISTS (SELECT 1 FROM `creature_template_model` WHERE `CreatureID` = 35419);
