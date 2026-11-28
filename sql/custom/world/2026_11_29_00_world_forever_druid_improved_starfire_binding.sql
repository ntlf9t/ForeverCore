-- Restore the Classic Improved Starfire proc-chance script binding.
-- The original migration is recorded as applied, but the binding is absent from live world data.
-- This is safe to run again.
DELETE FROM `spell_script_names`
WHERE `spell_id` = 16850
  AND `ScriptName` = 'classic_spell_dru_improved_starfire';

INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`)
VALUES (16850, 'classic_spell_dru_improved_starfire');
