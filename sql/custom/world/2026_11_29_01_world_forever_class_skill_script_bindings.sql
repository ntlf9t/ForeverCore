-- Restore Classic class-skill bindings overwritten by the generic proc-script migration and bind scripts added later without a row.
-- Also remove retail scripts that do not match the Classic spell layouts. Safe to run again.

DELETE FROM `spell_script_names`
WHERE `ScriptName` IN
(
  'classic_spell_mage_arcane_concentration',
  'classic_spell_mage_frostbite',
  'classic_spell_mage_winters_chill',
  'classic_spell_pal_illumination',
  'classic_spell_pal_reckoning_stored',
  'classic_spell_rog_improved_kick',
  'classic_spell_rog_initiative',
  'classic_spell_rog_ruthlessness',
  'classic_spell_warr_unbridled_wrath',
  'classic_talent_warl_nightfall',
  'classic_spell_talent_ability_proc_chance',
  'classic_spell_pri_dark_inspiration_mind_blast',
  'classic_spell_pri_dark_inspiration_mind_flay',
  'classic_spell_pri_touch_of_weakness',
  'classic_spell_pri_shadowguard',
  'classic_spell_pri_holy_nova',
  'classic_spell_hun_readiness'
);

INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`) VALUES
(11213, 'classic_spell_mage_arcane_concentration'),
(11071, 'classic_spell_mage_frostbite'),
(11180, 'classic_spell_mage_winters_chill'),
(20210, 'classic_spell_pal_illumination'),
(1326084, 'classic_spell_pal_reckoning_stored'),
(13754, 'classic_spell_rog_improved_kick'),
(13976, 'classic_spell_rog_initiative'),
(14156, 'classic_spell_rog_ruthlessness'),
(12322, 'classic_spell_warr_unbridled_wrath'),
(18094, 'classic_talent_warl_nightfall'),
(12289, 'classic_spell_talent_ability_proc_chance'),
(12311, 'classic_spell_talent_ability_proc_chance'),
(19228, 'classic_spell_talent_ability_proc_chance'),
(19407, 'classic_spell_talent_ability_proc_chance'),
(8092, 'classic_spell_pri_dark_inspiration_mind_blast'),
(8102, 'classic_spell_pri_dark_inspiration_mind_blast'),
(8103, 'classic_spell_pri_dark_inspiration_mind_blast'),
(8104, 'classic_spell_pri_dark_inspiration_mind_blast'),
(8105, 'classic_spell_pri_dark_inspiration_mind_blast'),
(8106, 'classic_spell_pri_dark_inspiration_mind_blast'),
(10945, 'classic_spell_pri_dark_inspiration_mind_blast'),
(10946, 'classic_spell_pri_dark_inspiration_mind_blast'),
(10947, 'classic_spell_pri_dark_inspiration_mind_blast'),
(15407, 'classic_spell_pri_dark_inspiration_mind_flay'),
(17311, 'classic_spell_pri_dark_inspiration_mind_flay'),
(17312, 'classic_spell_pri_dark_inspiration_mind_flay'),
(17313, 'classic_spell_pri_dark_inspiration_mind_flay'),
(17314, 'classic_spell_pri_dark_inspiration_mind_flay'),
(18807, 'classic_spell_pri_dark_inspiration_mind_flay'),
(2652, 'classic_spell_pri_touch_of_weakness'),
(19261, 'classic_spell_pri_touch_of_weakness'),
(19262, 'classic_spell_pri_touch_of_weakness'),
(19264, 'classic_spell_pri_touch_of_weakness'),
(19265, 'classic_spell_pri_touch_of_weakness'),
(19266, 'classic_spell_pri_touch_of_weakness'),
(18137, 'classic_spell_pri_shadowguard'),
(19308, 'classic_spell_pri_shadowguard'),
(19309, 'classic_spell_pri_shadowguard'),
(19310, 'classic_spell_pri_shadowguard'),
(19311, 'classic_spell_pri_shadowguard'),
(19312, 'classic_spell_pri_shadowguard'),
(15237, 'classic_spell_pri_holy_nova'),
(15430, 'classic_spell_pri_holy_nova'),
(15431, 'classic_spell_pri_holy_nova'),
(27799, 'classic_spell_pri_holy_nova'),
(27800, 'classic_spell_pri_holy_nova'),
(27801, 'classic_spell_pri_holy_nova'),
(23989, 'classic_spell_hun_readiness');

-- The custom chance script now owns these four rows; do not run the generic filter as a second script.
DELETE FROM `spell_script_names`
WHERE `ScriptName` = 'classic_spell_proc_chance_from_effect'
  AND `spell_id` IN (12289, 12311, 19228, 19407);

-- Fire Power used one registration for both its SpellScript and AuraScript. Split direct-damage and periodic-damage bindings so each
-- hook is attached only to effects it supports.
DELETE FROM `spell_script_names` WHERE `ScriptName` = 'classic_spell_mage_fire_power_aura';
INSERT INTO `spell_script_names` (`spell_id`, `ScriptName`)
SELECT DISTINCT `spell_id`, 'classic_spell_mage_fire_power_aura'
FROM `spell_script_names`
WHERE `ScriptName` = 'classic_spell_mage_fire_power'
  AND `spell_id` NOT IN (2136, 2137, 2138, 8412, 8413, 10197, 10199,
                         2948, 8444, 8445, 8446, 10205, 10206, 10207, 400614);
DELETE FROM `spell_script_names`
WHERE `spell_id` = 400613
  AND `ScriptName` = 'classic_spell_mage_fire_power';

-- These retail scripts do not match the Classic layouts and are rejected at startup. Consecration and Flare use their Classic handlers.
DELETE FROM `spell_script_names`
WHERE (`spell_id` = 26573 AND `ScriptName` IN ('spell_pal_golden_path', 'spell_pal_golden_path_target_selector'))
   OR (`spell_id` = 1543 AND `ScriptName` = 'spell_hun_flare');
