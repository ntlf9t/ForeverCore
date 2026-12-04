-- Testing the Vessel (3123) targets owlbeasts in the Hinterlands, but its
-- capture spell and POI still referenced the old Feralas bear/wolf targets.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 17
  AND `SourceEntry` = 11886;

INSERT INTO `conditions`
    (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`,
     `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`,
     `ConditionValue1`, `ConditionValue2`, `ConditionValue3`,
     `ConditionStringValue1`, `NegativeCondition`, `ErrorType`, `ErrorTextId`,
     `ScriptName`, `Comment`)
VALUES
    (17, 0, 11886, 0, 0, 31, 1, 3, 2927, 0, '', 0, 0, 0, '',
     'Muisek vessel - dead Vicious Owlbeast'),
    (17, 0, 11886, 0, 0, 36, 1, 0, 0, 0, '', 1, 0, 0, '',
     'Muisek vessel - dead Vicious Owlbeast'),
    (17, 0, 11886, 0, 1, 31, 1, 3, 2928, 0, '', 0, 0, 0, '',
     'Muisek vessel - dead Primitive Owlbeast'),
    (17, 0, 11886, 0, 1, 36, 1, 0, 0, 0, '', 1, 0, 0, '',
     'Muisek vessel - dead Primitive Owlbeast'),
    (17, 0, 11886, 0, 2, 31, 1, 3, 2929, 0, '', 0, 0, 0, '',
     'Muisek vessel - dead Savage Owlbeast'),
    (17, 0, 11886, 0, 2, 36, 1, 0, 0, 0, '', 1, 0, 0, '',
     'Muisek vessel - dead Savage Owlbeast');

-- Replace the obsolete Feralas bear/wolf polygons with the owlbeast spawn
-- bands in the Hinterlands. The turn-in point (Idx1 = 0) remains unchanged.
DELETE FROM `quest_poi_points`
WHERE `QuestID` = 3123
  AND `Idx1` IN (1, 2);

INSERT INTO `quest_poi_points`
    (`QuestID`, `Idx1`, `Idx2`, `X`, `Y`, `Z`, `VerifiedBuild`)
VALUES
    (3123, 1, 0, -350, -3060, 0, 0),
    (3123, 1, 1, -350, -2460, 0, 0),
    (3123, 1, 2, 400, -2460, 0, 0),
    (3123, 1, 3, 400, -3060, 0, 0),
    (3123, 2, 0, -50, -4130, 0, 0),
    (3123, 2, 1, -50, -3570, 0, 0),
    (3123, 2, 2, 450, -3570, 0, 0),
    (3123, 2, 3, 450, -4130, 0, 0);

UPDATE `quest_poi`
SET `MapID` = 0,
    `UiMapID` = 1425,
    `VerifiedBuild` = 0
WHERE `QuestID` = 3123
  AND `Idx1` IN (1, 2);
