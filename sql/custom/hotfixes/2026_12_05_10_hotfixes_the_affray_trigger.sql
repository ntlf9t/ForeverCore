-- The Affray (1719): restore the missing classic ring trigger.
DELETE FROM `area_trigger` WHERE `ID` = 522;
INSERT INTO `area_trigger`
(`PosX`,`PosY`,`PosZ`,`ID`,`ContinentID`,`PhaseUseFlags`,`PhaseID`,`PhaseGroupID`,
 `Radius`,`BoxLength`,`BoxWidth`,`BoxHeight`,`BoxYaw`,`ShapeType`,`ShapeID`,
 `AreaTriggerActionSetID`,`Flags`,`VerifiedBuild`)
VALUES
(-1679.0, -4329.0, 2.8, 522, 1, 0, 0, 0,
 7.0, 0.0, 0.0, 0.0, 0.0, 0, 0, 0, 0, 0);

DELETE FROM `hotfix_data` WHERE `TableHash` = 441483745 AND `RecordId` = 522;
INSERT INTO `hotfix_data`
(`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`)
VALUES
(980143, 1096024586, 441483745, 522, 1, 0);
