SET NAMES utf8mb4;

DROP TABLE IF EXISTS world.tmp_professional_master_spell;
CREATE TABLE world.tmp_professional_master_spell (
  spell_id INT UNSIGNED PRIMARY KEY,
  en_name VARCHAR(64) NOT NULL,
  cn_name VARCHAR(64) NOT NULL,
  profession_group TINYINT UNSIGNED NOT NULL,
  icon_id INT UNSIGNED NOT NULL,
  description_en VARCHAR(255) NOT NULL,
  description_cn VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO world.tmp_professional_master_spell VALUES
(932001,'Cooking Master','烹饪大师',1,136245,'Increases Stamina by 1% and restores 5 health and 5 mana every 5 sec.','耐力提高1%，每5秒恢复5点生命值和5点法力值。'),
(932002,'Fishing Master','钓鱼大师',1,136245,'Increases Stamina by 1% and restores 5 health and 5 mana every 5 sec.','耐力提高1%，每5秒恢复5点生命值和5点法力值。'),
(932003,'First Aid Master','急救大师',1,136245,'Increases Stamina by 1% and restores 5 health and 5 mana every 5 sec.','耐力提高1%，每5秒恢复5点生命值和5点法力值。'),
(932004,'Enchanting Master','附魔大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932005,'Engineering Master','工程学大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932006,'Herbalism Master','草药学大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932007,'Leatherworking Master','制皮大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932008,'Tailoring Master','裁缝大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932009,'Mining Master','采矿大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932010,'Skinning Master','剥皮大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932011,'Alchemy Master','炼金术大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932012,'Blacksmithing Master','锻造大师',2,135326,'Increases damage dealt by 1% and reduces all damage taken by 1%.','伤害提高1%，受到的所有伤害降低1%。'),
(932013,'Secondary Profession Grandmaster','副业宗师',1,136245,'Increases Stamina by 3% and restores 15 health and 15 mana every 5 sec.','耐力提高3%，每5秒恢复15点生命值和15点法力值。'),
(932014,'Primary Profession Grandmaster','工匠宗师',2,135326,'Increases damage dealt by 9% and reduces all damage taken by 9%.','伤害提高9%，受到的所有伤害降低9%。');

DELETE FROM hotfixes.hotfix_data
WHERE (TableHash IN (1187407512,3322146344,4096770149,3689412649,1720692227,501138918,3776013982)
       AND RecordId BETWEEN 932001 AND 932014)
   OR (TableHash=4030871717 AND RecordId BETWEEN 9320010 AND 9320143);
DELETE FROM hotfixes.spell_name WHERE ID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_name_locale WHERE ID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_misc WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_effect WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_aura_options WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_categories WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_interrupts WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.spell_levels WHERE SpellID BETWEEN 932001 AND 932014;
DELETE FROM hotfixes.hotfix_blob WHERE TableHash=3776013982 AND RecordId BETWEEN 932001 AND 932014;

INSERT INTO hotfixes.spell_name
SELECT spell_id,en_name,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.spell_name_locale
SELECT spell_id,'zhCN',cn_name,70938 FROM world.tmp_professional_master_spell;

DROP TABLE IF EXISTS hotfixes.tmp_professional_master_misc;
CREATE TEMPORARY TABLE hotfixes.tmp_professional_master_misc AS
SELECT misc.*, source.spell_id, source.icon_id
FROM (SELECT * FROM hotfixes.spell_misc WHERE SpellID=23768 ORDER BY VerifiedBuild DESC LIMIT 1) misc
CROSS JOIN world.tmp_professional_master_spell source;
UPDATE hotfixes.tmp_professional_master_misc
SET ID=spell_id, SpellID=spell_id, Attributes1=-2147483648,
    Attributes6=Attributes6|1024, SpellIconFileDataID=icon_id, VerifiedBuild=70938;
INSERT INTO hotfixes.spell_misc (
  ID, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, SpellID, VerifiedBuild)
SELECT ID, Attributes1, Attributes2, Attributes3, Attributes4, Attributes5, Attributes6,
  Attributes7, Attributes8, Attributes9, Attributes10, Attributes11, Attributes12,
  Attributes13, Attributes14, Attributes15, Attributes16, Attributes17,
  DifficultyID, CastingTimeIndex, DurationIndex, PvPDurationIndex, RangeIndex,
  SchoolMask, Speed, LaunchDelay, MinDuration, SpellIconFileDataID,
  ActiveIconFileDataID, ContentTuningID, ShowFutureSpellPlayerConditionID,
  SpellVisualScript, ActiveSpellVisualScript, SpellID, VerifiedBuild
FROM hotfixes.tmp_professional_master_misc;

INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,ScalingClass,VerifiedBuild)
SELECT spell_id*10+1,spell_id,0,0,6,80,0,0,2,0,1,0,0,0,0,70938
FROM world.tmp_professional_master_spell WHERE profession_group=1;
INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,ScalingClass,VerifiedBuild)
SELECT spell_id*10+2,spell_id,0,1,6,161,
       CASE WHEN spell_id=932013 THEN 5 ELSE 1 END,0,0,0,1,0,0,0,0,70938
FROM world.tmp_professional_master_spell WHERE profession_group=1;
INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,ScalingClass,VerifiedBuild)
SELECT spell_id*10+3,spell_id,0,2,6,85,
       CASE WHEN spell_id=932013 THEN 14 ELSE 4 END,0,0,0,1,0,0,0,0,70938
FROM world.tmp_professional_master_spell WHERE profession_group=1;
INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,ScalingClass,VerifiedBuild)
SELECT spell_id*10+1,spell_id,0,0,6,79,0,0,127,0,1,0,0,0,0,70938
FROM world.tmp_professional_master_spell WHERE profession_group=2;
INSERT INTO hotfixes.spell_effect
  (ID,SpellID,DifficultyID,EffectIndex,Effect,EffectAura,EffectBasePoints,EffectRealPointsPerLevel,
   EffectMiscValue1,EffectMiscValue2,ImplicitTarget1,ImplicitTarget2,EffectAmplitude,Coefficient,ScalingClass,VerifiedBuild)
SELECT spell_id*10+2,spell_id,0,1,6,87,0,0,127,0,1,0,0,0,0,70938
FROM world.tmp_professional_master_spell WHERE profession_group=2;

INSERT INTO hotfixes.spell_aura_options
  (ID,DifficultyID,CumulativeAura,ProcCategoryRecovery,ProcChance,ProcCharges,SpellProcsPerMinuteID,ProcTypeMask1,ProcTypeMask2,SpellID,VerifiedBuild)
SELECT spell_id,0,0,0,101,0,0,0,0,spell_id,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.spell_categories
  (ID,DifficultyID,Category,DefenseType,DiminishType,DispelType,Mechanic,PreventionType,StartRecoveryCategory,ChargeCategory,SpellID,VerifiedBuild)
SELECT spell_id,0,0,0,0,0,0,0,0,0,spell_id,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.spell_interrupts
  (ID,DifficultyID,InterruptFlags,AuraInterruptFlags1,AuraInterruptFlags2,ChannelInterruptFlags1,ChannelInterruptFlags2,SpellID,VerifiedBuild)
SELECT spell_id,0,0,0,0,0,0,spell_id,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.spell_levels
  (ID,DifficultyID,MaxLevel,MaxPassiveAuraLevel,BaseLevel,SpellLevel,SpellID,VerifiedBuild)
SELECT spell_id,0,0,0,0,1,spell_id,70938 FROM world.tmp_professional_master_spell;

INSERT INTO hotfixes.hotfix_blob (TableHash,RecordId,locale,`Blob`,VerifiedBuild)
SELECT 3776013982,spell_id,'enUS',CONCAT(CHAR(0),CHAR(0),description_en,CHAR(0)),70938
FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_blob (TableHash,RecordId,locale,`Blob`,VerifiedBuild)
SELECT 3776013982,spell_id,'zhCN',CONCAT(CHAR(0),CHAR(0),description_cn,CHAR(0)),70938
FROM world.tmp_professional_master_spell;

SET @hid=(SELECT IFNULL(MAX(Id),0) FROM hotfixes.hotfix_data);
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,1187407512,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,3322146344,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,4096770149,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,3689412649,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,1720692227,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,501138918,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,3776013982,spell_id,1,70938 FROM world.tmp_professional_master_spell;
INSERT INTO hotfixes.hotfix_data (Id,UniqueId,TableHash,RecordId,Status,VerifiedBuild)
SELECT @hid:=@hid+1,@hid,4030871717,ID,1,70938
FROM hotfixes.spell_effect WHERE SpellID BETWEEN 932001 AND 932014;

DROP TABLE hotfixes.tmp_professional_master_misc;
DROP TABLE world.tmp_professional_master_spell;
