-- These spells were present through DB2 copy-table IDs or later hotfix rows; restore the mappings
-- that an earlier log classified as missing before the active spell store was fully available.
REPLACE INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(131474,'spell_gen_fishing'),
(185313,'spell_rog_shadow_focus'),
(185313,'spell_rog_shot_in_the_dark'),
(457803,'spell_mage_molten_fury'),
(473520,'spell_hun_shrapnel_shot');
