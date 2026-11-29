-- The live vendor container templates initially used 139815/139816, which are
-- not present in the client's CreatureDisplayInfo store. Reuse the display IDs
-- already assigned to the equivalent container templates 256570/256571/256575.
UPDATE `creature_template_model`
SET `CreatureDisplayID` = 139715
WHERE `CreatureID` = 256738 AND `Idx` = 0 AND `CreatureDisplayID` = 139815;

UPDATE `creature_template_model`
SET `CreatureDisplayID` = 139716
WHERE `CreatureID` = 256739 AND `Idx` = 0 AND `CreatureDisplayID` = 139816;

UPDATE `creature_template_model`
SET `CreatureDisplayID` = 139718
WHERE `CreatureID` = 256741 AND `Idx` = 0 AND `CreatureDisplayID` = 139815;
