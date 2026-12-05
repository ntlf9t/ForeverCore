-- These retail spell IDs have no loadable spell definitions in the configured
-- Forever client data. Their bindings cannot be attached by the server.
-- Classic fishing spells have their own effects; do not rebind the retail script.
DELETE FROM `spell_script_names`
WHERE (`spell_id` = 131474 AND `ScriptName` = 'spell_gen_fishing')
   OR (`spell_id` = 185313 AND `ScriptName` IN ('spell_rog_shadow_focus', 'spell_rog_shot_in_the_dark'))
   OR (`spell_id` = 457803 AND `ScriptName` = 'spell_mage_molten_fury')
   OR (`spell_id` = 473520 AND `ScriptName` = 'spell_hun_shrapnel_shot');
