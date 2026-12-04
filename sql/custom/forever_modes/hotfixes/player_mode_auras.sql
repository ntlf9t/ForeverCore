SET NAMES utf8mb4;
-- 孤勇 Buff 统一为单个 931001 光环：
--   effect 0: 玻璃大炮伤害  effect 1: 玻璃大炮承伤
--   effect 2: 永久伤害      effect 3: 永久承伤
--   effect 4: 永久生命

DELETE FROM hotfixes.hotfix_data WHERE (TableHash=1187407512 AND RecordId BETWEEN 931001 AND 931006)
   OR (TableHash=3322146344 AND RecordId BETWEEN 931001 AND 931006)
   OR (TableHash=4030871717 AND RecordId BETWEEN 2933001 AND 2933006)
   OR (TableHash IN (4096770149,3689412649,1720692227,501138918,3776013982) AND RecordId BETWEEN 931001 AND 931008)
   OR (TableHash IN (1187407512,3322146344) AND RecordId = 931007)
   OR (TableHash IN (1187407512,3322146344) AND RecordId = 931008)
   OR (TableHash=4030871717 AND RecordId IN (2933007,2933008,2933009));
DELETE FROM hotfixes.spell_name WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_name_locale WHERE ID BETWEEN 931001 AND 931006 AND locale='zhCN';
DELETE FROM hotfixes.spell_misc WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_effect WHERE ID BETWEEN 2933001 AND 2933006;
DELETE FROM hotfixes.spell_aura_options WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_categories WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_interrupts WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_levels WHERE ID BETWEEN 931001 AND 931006;
DELETE FROM hotfixes.spell_name WHERE ID IN (931007,931008);
DELETE FROM hotfixes.spell_name_locale WHERE ID IN (931007,931008) AND locale = 'zhCN';
DELETE FROM hotfixes.spell_misc WHERE ID IN (931007,931008);
DELETE FROM hotfixes.spell_effect WHERE SpellID IN (931007,931008);
DELETE FROM hotfixes.spell_aura_options WHERE ID IN (931007,931008);
DELETE FROM hotfixes.spell_categories WHERE ID IN (931007,931008);
DELETE FROM hotfixes.spell_interrupts WHERE ID IN (931007,931008);
DELETE FROM hotfixes.spell_levels WHERE ID IN (931007,931008);
DELETE FROM hotfixes.hotfix_blob
 WHERE TableHash = 3776013982 AND RecordId BETWEEN 931001 AND 931008 AND locale IN ('enUS','zhCN');

INSERT INTO hotfixes.spell_name (ID,Name,VerifiedBuild) VALUES
(931001,'孤勇者',70938),
(931007,'孤勇拜访者',70938),
(931008,'孤勇者生存大师',70938);

INSERT INTO hotfixes.spell_name_locale (ID,locale,Name_lang,VerifiedBuild) VALUES
(931001,'zhCN','孤勇者',70938),
(931007,'zhCN','孤勇拜访者',70938),
(931008,'zhCN','孤勇者生存大师',70938);

DROP TABLE IF EXISTS hotfixes.tmp_lone_spell_misc;
CREATE TEMPORARY TABLE hotfixes.tmp_lone_spell_misc AS
SELECT misc.*
FROM (
  SELECT * FROM hotfixes.spell_misc
  WHERE SpellID = 23768
  ORDER BY VerifiedBuild DESC
  LIMIT 1
) AS misc;

UPDATE hotfixes.tmp_lone_spell_misc
SET ID = 931001,
    SpellID = 931001,
    VerifiedBuild = 70938;

INSERT INTO hotfixes.spell_misc
SELECT * FROM hotfixes.tmp_lone_spell_misc;

INSERT INTO hotfixes.spell_misc
SELECT 931007, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, 931007, 70938
FROM hotfixes.tmp_lone_spell_misc LIMIT 1;
INSERT INTO hotfixes.spell_misc
SELECT 931008, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, 931008, 70938
FROM hotfixes.tmp_lone_spell_misc LIMIT 1;

UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 4914153 WHERE ID = 931001;
UPDATE hotfixes.spell_misc SET Attributes1 = -2147483648 WHERE ID = 931001;
UPDATE hotfixes.spell_misc SET Attributes6 = Attributes6 | 1024 WHERE ID = 931001;
UPDATE hotfixes.spell_misc SET Attributes9 = Attributes9 | 4096 WHERE ID = 931001;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 4914153 WHERE ID = 931007;
UPDATE hotfixes.spell_misc SET Attributes6 = Attributes6 | 1024 WHERE ID = 931007;
UPDATE hotfixes.spell_misc SET SpellIconFileDataID = 4914153 WHERE ID = 931008;
UPDATE hotfixes.spell_misc SET Attributes1 = -2147483648, Attributes6 = Attributes6 | 1024 WHERE ID = 931008;

DROP TABLE hotfixes.tmp_lone_spell_misc;

INSERT INTO hotfixes.spell_aura_options
  (ID,DifficultyID,CumulativeAura,ProcCategoryRecovery,ProcChance,ProcCharges,SpellProcsPerMinuteID,ProcTypeMask1,ProcTypeMask2,SpellID,VerifiedBuild)
VALUES (931001,0,0,0,101,0,0,0,0,931001,70938);
INSERT INTO hotfixes.spell_categories
  (ID,DifficultyID,Category,DefenseType,DiminishType,DispelType,Mechanic,PreventionType,StartRecoveryCategory,ChargeCategory,SpellID,VerifiedBuild)
VALUES (931001,0,0,0,0,0,0,0,0,0,931001,70938);
INSERT INTO hotfixes.spell_interrupts
  (ID,DifficultyID,InterruptFlags,AuraInterruptFlags1,AuraInterruptFlags2,ChannelInterruptFlags1,ChannelInterruptFlags2,SpellID,VerifiedBuild)
VALUES (931001,0,0,0,0,0,0,931001,70938);
INSERT INTO hotfixes.spell_levels
  (ID,DifficultyID,MaxLevel,MaxPassiveAuraLevel,BaseLevel,SpellLevel,SpellID,VerifiedBuild)
VALUES (931001,0,0,0,0,1,931001,70938);
INSERT INTO hotfixes.spell_aura_options
  (ID,DifficultyID,CumulativeAura,ProcCategoryRecovery,ProcChance,ProcCharges,SpellProcsPerMinuteID,ProcTypeMask1,ProcTypeMask2,SpellID,VerifiedBuild)
VALUES (931007,0,0,0,101,0,0,0,0,931007,70938);
INSERT INTO hotfixes.spell_categories
  (ID,DifficultyID,Category,DefenseType,DiminishType,DispelType,Mechanic,PreventionType,StartRecoveryCategory,ChargeCategory,SpellID,VerifiedBuild)
VALUES (931007,0,0,0,0,0,0,0,0,0,931007,70938);
INSERT INTO hotfixes.spell_interrupts
  (ID,DifficultyID,InterruptFlags,AuraInterruptFlags1,AuraInterruptFlags2,ChannelInterruptFlags1,ChannelInterruptFlags2,SpellID,VerifiedBuild)
VALUES (931007,0,0,0,0,0,0,931007,70938);
INSERT INTO hotfixes.spell_levels
  (ID,DifficultyID,MaxLevel,MaxPassiveAuraLevel,BaseLevel,SpellLevel,SpellID,VerifiedBuild)
VALUES (931007,0,0,0,0,1,931007,70938);
INSERT INTO hotfixes.spell_aura_options
  (ID,DifficultyID,CumulativeAura,ProcCategoryRecovery,ProcChance,ProcCharges,SpellProcsPerMinuteID,ProcTypeMask1,ProcTypeMask2,SpellID,VerifiedBuild)
VALUES (931008,0,0,0,101,0,0,0,0,931008,70938);
INSERT INTO hotfixes.spell_categories
  (ID,DifficultyID,Category,DefenseType,DiminishType,DispelType,Mechanic,PreventionType,StartRecoveryCategory,ChargeCategory,SpellID,VerifiedBuild)
VALUES (931008,0,0,0,0,0,0,0,0,0,931008,70938);
INSERT INTO hotfixes.spell_interrupts
  (ID,DifficultyID,InterruptFlags,AuraInterruptFlags1,AuraInterruptFlags2,ChannelInterruptFlags1,ChannelInterruptFlags2,SpellID,VerifiedBuild)
VALUES (931008,0,0,0,0,0,0,931008,70938);
INSERT INTO hotfixes.spell_levels
  (ID,DifficultyID,MaxLevel,MaxPassiveAuraLevel,BaseLevel,SpellLevel,SpellID,VerifiedBuild)
VALUES (931008,0,0,0,0,1,931008,70938);

INSERT INTO hotfixes.hotfix_blob (TableHash,RecordId,locale,`Blob`,VerifiedBuild) VALUES
(3776013982,931001,'enUS',CONCAT(
  CHAR(0),CHAR(0),'Glass Cannon: damage +$w1%, damage taken +$w2%. Lone: damage +$w3%, damage taken +$w4%, health +$w5%.',
  CHAR(0)),70938),
(3776013982,931001,'zhCN',CONCAT(
  CHAR(0),CHAR(0),'玻璃大炮：伤害 +$w1%，承伤 +$w2%。孤勇模式加成：伤害 +$w3%，承伤 +$w4%，生命 +$w5%。',
  CHAR(0)),70938),
(3776013982,931007,'enUS',CONCAT(CHAR(0),CHAR(0),'Allows entering the lone world without gaining lone effects.',CHAR(0)),70938),
(3776013982,931007,'zhCN',CONCAT(CHAR(0),CHAR(0),'允许进入孤勇位面，不获得任何孤勇属性。',CHAR(0)),70938),
(3776013982,931008,'enUS',CONCAT(CHAR(0),CHAR(0),'Permanently increases damage and maximum health by 10%.',CHAR(0)),70938),
(3776013982,931008,'zhCN',CONCAT(CHAR(0),CHAR(0),'永久提高伤害和最大生命10%。',CHAR(0)),70938);

INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,
   ScalingClass,VerifiedBuild) VALUES
(2933001,931001,0,0,6,79,0,0,127,0,1,0,0,0,0,70938),
(2933002,931001,0,1,6,87,0,0,127,0,1,0,0,0,0,70938),
(2933003,931001,0,2,6,79,0,0,127,0,1,0,0,0,0,70938),
(2933004,931001,0,3,6,87,0,0,127,0,1,0,0,0,0,70938),
(2933005,931001,0,4,6,133,0,0,0,0,1,0,0,0,0,70938),
(2933007,931007,0,0,6,79,-1,0,127,0,1,0,0,0,0,70938),
(2933008,931008,0,0,6,79,9,0,127,0,1,0,0,0,0,70938),
(2933009,931008,0,1,6,133,9,0,0,0,1,0,0,0,0,70938);

SET @hid = (SELECT IFNULL(MAX(Id),0) FROM hotfixes.hotfix_data);
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild) VALUES
(@hid := @hid + 1, @hid, 1187407512, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 3322146344, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933001, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933002, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933003, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933004, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933005, 1, 70938),
(@hid := @hid + 1, @hid, 4096770149, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 3689412649, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 1720692227, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 501138918, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 3776013982, 931001, 1, 70938),
(@hid := @hid + 1, @hid, 1187407512, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 3322146344, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933007, 1, 70938),
(@hid := @hid + 1, @hid, 4096770149, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 3689412649, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 1720692227, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 501138918, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 3776013982, 931007, 1, 70938),
(@hid := @hid + 1, @hid, 1187407512, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 3322146344, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933008, 1, 70938),
(@hid := @hid + 1, @hid, 4030871717, 2933009, 1, 70938),
(@hid := @hid + 1, @hid, 4096770149, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 3689412649, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 1720692227, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 501138918, 931008, 1, 70938),
(@hid := @hid + 1, @hid, 3776013982, 931008, 1, 70938);

SELECT ID,Name FROM hotfixes.spell_name WHERE ID BETWEEN 931001 AND 931006;
