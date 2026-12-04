-- The Eastern Kingdoms (4002) has no regular objectives: AddQuestAndCheckCompletion
-- immediately makes it turn-in ready. Keep its sole POI fixed on Thrall so the
-- client can display the active quest/turn-in tracking marker.
UPDATE `quest_poi`
SET `Flags` = 1,
    `QuestObjectID` = 4949,
    `MapID` = 1,
    `UiMapID` = 1454,
    `VerifiedBuild` = 0
WHERE `QuestID` = 4002
  AND `ObjectiveIndex` = -1;

UPDATE `quest_poi_points`
SET `X` = 1920,
    `Y` = -4126,
    `Z` = 43,
    `VerifiedBuild` = 0
WHERE `QuestID` = 4002
  AND `Idx1` = 0
  AND `Idx2` = 0;
