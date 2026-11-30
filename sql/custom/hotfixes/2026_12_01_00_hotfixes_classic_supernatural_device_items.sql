-- "A Supernatural Device" (8922/8923) gives these quest-bound containers on accept.
-- The 70399 client no longer contains either item, so accepting the quests failed before it entered the log.
DELETE FROM `item` WHERE `ID` IN (21985, 22382);
INSERT INTO `item`
    (`ID`, `ClassID`, `SubclassID`, `Material`, `InventoryType`, `SheatheType`,
     `ItemPetFoodID`, `SoundOverrideSubclassID`, `IconFileDataID`, `ItemGroupSoundsID`,
     `ContentTuningID`, `ModifiedCraftingReagentItemID`, `Unknown1200`, `CraftingQualityID`,
     `ItemSquishEraID`, `RecraftReagentCountPercentage`, `OrderSource`, `VerifiedBuild`)
VALUES
    (21985, 12, 0, 4, 0, 0, 0, -1, 133344, 0, 0, 0, 0, 0, 0, 0.0, 0, 70399),
    (22382, 12, 0, 4, 0, 0, 0, -1, 133344, 0, 0, 0, 0, 0, 0, 0.0, 0, 70399);

DELETE FROM `item_sparse` WHERE `ID` IN (21985, 22382);
INSERT INTO `item_sparse`
    (`ID`, `Description`, `Display3`, `Display2`, `Display1`, `Display`, `ExpansionID`,
     `DmgVariance`, `LimitCategory`, `DurationInInventory`, `QualityModifier`, `BagFamily`,
     `StartQuestID`, `LanguageID`, `ItemRange`, `StatPercentageOfSocket1`, `StatPercentageOfSocket2`,
     `StatPercentageOfSocket3`, `StatPercentageOfSocket4`, `StatPercentageOfSocket5`,
     `StatPercentageOfSocket6`, `StatPercentageOfSocket7`, `StatPercentageOfSocket8`,
     `StatPercentageOfSocket9`, `StatPercentageOfSocket10`, `StatPercentEditor1`,
     `StatPercentEditor2`, `StatPercentEditor3`, `StatPercentEditor4`, `StatPercentEditor5`,
     `StatPercentEditor6`, `StatPercentEditor7`, `StatPercentEditor8`, `StatPercentEditor9`,
     `StatPercentEditor10`, `StatModifierBonusStat1`, `StatModifierBonusStat2`,
     `StatModifierBonusStat3`, `StatModifierBonusStat4`, `StatModifierBonusStat5`,
     `StatModifierBonusStat6`, `StatModifierBonusStat7`, `StatModifierBonusStat8`,
     `StatModifierBonusStat9`, `StatModifierBonusStat10`, `Stackable`, `MaxCount`,
     `MinReputation`, `RequiredAbility`, `AllowableRace1`, `AllowableRace2`, `SellPrice`,
     `BuyPrice`, `VendorStackCount`, `PriceVariance`, `PriceRandomValue`, `Flags1`, `Flags2`,
     `Flags3`, `Flags4`, `Flags5`, `FactionRelated`, `ModifiedCraftingReagentItemID`,
     `ContentTuningID`, `PlayerLevelToItemLevelCurveID`, `ItemLevelOffsetCurveID`,
     `ItemLevelOffsetItemLevel`, `ItemSquishEraID`, `ItemNameDescriptionID`,
     `RequiredTransmogHoliday`, `RequiredHoliday`, `GemProperties`, `SocketMatchEnchantmentId`,
     `TotemCategoryID`, `InstanceBound`, `ZoneBound1`, `ZoneBound2`, `ItemSet`, `LockID`,
     `PageID`, `ItemDelay`, `MinFactionID`, `RequiredSkillRank`, `RequiredSkill`, `ItemLevel`,
     `AllowableClass`, `ArtifactID`, `SpellWeight`, `SpellWeightCategory`, `SocketType1`,
     `SocketType2`, `SocketType3`, `SheatheType`, `Material`, `PageMaterialID`, `Bonding`,
     `DamageDamageType`, `ContainerSlots`, `RequiredPVPMedal`, `RequiredPVPRank`,
     `RequiredLevel`, `InventoryType`, `OverallQualityID`, `AmmunitionType`, `VerifiedBuild`)
VALUES
    (21985, '', '', '', '', 'Sealed Blood Container', 0, 0.0, 0, 0, 0.0, 0, 0, 0, 0.0,
     0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
     -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 0, 0, -1, -1, 0, 0, 1, 1.0, 1.0,
     0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
     0, 60, -1, 0, 0, 0, 0, 0, 0, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 70399),
    (22382, '', '', '', '', 'Sealed Venom Container', 0, 0.0, 0, 0, 0.0, 0, 0, 0, 0.0,
     0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
     -1, -1, -1, -1, -1, -1, -1, -1, -1, -1, 1, 1, 0, 0, -1, -1, 0, 0, 1, 1.0, 1.0,
     0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
     0, 60, -1, 0, 0, 0, 0, 0, 0, 0, 4, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 70399);

DELETE FROM `item_sparse_locale`
WHERE `ID` IN (21985, 22382) AND `locale` = 'zhCN';

INSERT INTO `item_sparse_locale`
    (`ID`, `locale`, `Description_lang`, `Display3_lang`, `Display2_lang`, `Display1_lang`,
     `Display_lang`, `VerifiedBuild`)
VALUES
    (21985, 'zhCN', '', '', '', '', '封起来的血液容器', 70399),
    (22382, 'zhCN', '', '', '', '', '封起来的毒液容器', 70399);

DELETE FROM `hotfix_data`
WHERE `Id` IN (2026120101, 2026120102, 2026120103, 2026120104);

INSERT INTO `hotfix_data`
    (`Id`, `UniqueId`, `TableHash`, `RecordId`, `Status`, `VerifiedBuild`)
VALUES
    (2026120101, 4294645900, 1344507586, 21985, 1, 70399),
    (2026120102, 4294645901, 2442913102, 21985, 1, 70399),
    (2026120103, 4294645902, 1344507586, 22382, 1, 70399),
    (2026120104, 4294645903, 2442913102, 22382, 1, 70399);
