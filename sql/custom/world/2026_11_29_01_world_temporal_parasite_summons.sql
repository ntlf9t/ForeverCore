-- Quest 4971 uses three server-side spells to summon creature 10717.
-- The imported effects still use the 3.3.5 summon enum (41) and lack a
-- summon-properties ID. In the current core, 28 is SPELL_EFFECT_SUMMON and
-- property 64 is the standard hostile creature summon.
UPDATE `serverside_spell_effect`
SET `Effect` = 28, `EffectMiscValue2` = 64
WHERE `SpellID` IN (16619, 16630, 16631)
  AND `EffectIndex` = 0
  AND `DifficultyID` = 0
  AND `EffectMiscValue1` = 10717;
