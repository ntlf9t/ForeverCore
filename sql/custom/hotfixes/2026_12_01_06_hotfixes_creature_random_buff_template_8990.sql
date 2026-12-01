SET NAMES utf8mb4;

-- Undo the single-8990 display approach. Each 930xxx spell remains a separate
-- client-visible affix and copies a client-visible world-buff display definition.
DELETE FROM hotfixes.hotfix_data
WHERE TableHash = 1187407512 AND RecordId = 8990;
DELETE FROM hotfixes.spell_name_locale WHERE ID = 8990 AND locale = 'zhCN';
DELETE FROM hotfixes.spell_name WHERE ID = 8990;

DELETE FROM hotfixes.spell_name_locale
WHERE ID BETWEEN 930001 AND 930030 AND locale = 'zhCN';
INSERT INTO hotfixes.spell_name_locale (ID, locale, Name_lang, VerifiedBuild)
SELECT ID, 'zhCN', Name, 70938
FROM hotfixes.spell_name
WHERE ID BETWEEN 930001 AND 930030;

DROP TABLE IF EXISTS hotfixes.tmp_crb_spell_misc;
CREATE TEMPORARY TABLE hotfixes.tmp_crb_spell_misc AS
SELECT misc.*, crb.SpellID AS customSpellId
FROM (
  SELECT * FROM hotfixes.spell_misc
  WHERE SpellID = 23768
  ORDER BY VerifiedBuild DESC
  LIMIT 1
) AS misc
CROSS JOIN (
  SELECT DISTINCT SpellID
  FROM hotfixes.spell_misc
  WHERE SpellID BETWEEN 930001 AND 930030
) AS crb;

DELETE FROM hotfixes.spell_misc WHERE SpellID BETWEEN 930001 AND 930030;

UPDATE hotfixes.tmp_crb_spell_misc
SET ID = customSpellId,
    SpellID = customSpellId,
    VerifiedBuild = 70938;

INSERT INTO hotfixes.spell_misc (
  ID, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, SpellID, VerifiedBuild
)
SELECT
  ID, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, SpellID, VerifiedBuild
FROM hotfixes.tmp_crb_spell_misc;

DROP TABLE hotfixes.tmp_crb_spell_misc;

UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135326 WHERE SpellID BETWEEN 930001 AND 930007;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 132155 WHERE SpellID BETWEEN 930008 AND 930013;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135880 WHERE SpellID BETWEEN 930014 AND 930017;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 134952 WHERE SpellID = 930018;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135940 WHERE SpellID = 930019;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135824 WHERE SpellID = 930020;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 136104 WHERE SpellID = 930021;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135850 WHERE SpellID = 930022;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 136191 WHERE SpellID = 930023;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 136146 WHERE SpellID = 930024;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 136206 WHERE SpellID = 930025;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135911 WHERE SpellID = 930026;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 132302 WHERE SpellID = 930027;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 134811 WHERE SpellID = 930028;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 135824 WHERE SpellID = 930029;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 133951 WHERE SpellID = 930030;
UPDATE hotfixes.spell_misc SET Attributes6 = Attributes6 | 1024
WHERE SpellID BETWEEN 930001 AND 930030;

DELETE FROM hotfixes.hotfix_data
WHERE RecordId BETWEEN 930001 AND 930030
  AND TableHash IN (4096770149,3689412649,1720692227,501138918,3776013982);
DELETE FROM hotfixes.spell_aura_options WHERE SpellID BETWEEN 930001 AND 930030;
DELETE FROM hotfixes.spell_categories WHERE SpellID BETWEEN 930001 AND 930030;
DELETE FROM hotfixes.spell_interrupts WHERE SpellID BETWEEN 930001 AND 930030;
DELETE FROM hotfixes.spell_levels WHERE SpellID BETWEEN 930001 AND 930030;
DELETE FROM hotfixes.hotfix_blob
WHERE TableHash = 3776013982 AND RecordId BETWEEN 930001 AND 930030
  AND locale IN ('enUS','zhCN');

INSERT INTO hotfixes.spell_aura_options
  (ID,DifficultyID,CumulativeAura,ProcCategoryRecovery,ProcChance,ProcCharges,SpellProcsPerMinuteID,ProcTypeMask1,ProcTypeMask2,SpellID,VerifiedBuild)
SELECT ID,0,0,0,101,0,0,0,0,ID,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.spell_categories
  (ID,DifficultyID,Category,DefenseType,DiminishType,DispelType,Mechanic,PreventionType,StartRecoveryCategory,ChargeCategory,SpellID,VerifiedBuild)
SELECT ID,0,0,0,0,0,0,0,0,0,ID,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.spell_interrupts
  (ID,DifficultyID,InterruptFlags,AuraInterruptFlags1,AuraInterruptFlags2,ChannelInterruptFlags1,ChannelInterruptFlags2,SpellID,VerifiedBuild)
SELECT ID,0,0,0,0,0,0,ID,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.spell_levels
  (ID,DifficultyID,MaxLevel,MaxPassiveAuraLevel,BaseLevel,SpellLevel,SpellID,VerifiedBuild)
SELECT ID,0,0,0,0,1,ID,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;

INSERT INTO hotfixes.hotfix_blob (TableHash,RecordId,locale,`Blob`,VerifiedBuild)
SELECT 3776013982,ID,'enUS',CONCAT(CHAR(0),Name,CHAR(0),Name,CHAR(0)),70938
FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.hotfix_blob (TableHash,RecordId,locale,`Blob`,VerifiedBuild)
SELECT 3776013982,ID,'zhCN',CONCAT(CHAR(0),Name,CHAR(0),Name,CHAR(0)),70938
FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;

SET @hid = (SELECT IFNULL(MAX(Id),0) FROM hotfixes.hotfix_data);
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid := @hid + 1,@hid,4096770149,ID,1,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid := @hid + 1,@hid,3689412649,ID,1,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid := @hid + 1,@hid,1720692227,ID,1,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid := @hid + 1,@hid,501138918,ID,1,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid := @hid + 1,@hid,3776013982,ID,1,70938 FROM hotfixes.spell_name WHERE ID BETWEEN 930001 AND 930030;
