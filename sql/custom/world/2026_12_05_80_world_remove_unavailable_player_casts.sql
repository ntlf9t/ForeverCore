-- Remove obsolete Darkspear introductory summon spells. The Forever Classic data
-- no longer contains these spell definitions, so first login must not cast them.
DELETE FROM `playercreateinfo_cast_spell` WHERE `spell` IN (71033, 91404);
