-- Irradiated Aura (80653) comes from the retail 7.x Gnome starting-spell data.
-- The Forever client has no matching spell record, so casting it at login fails.
DELETE FROM `playercreateinfo_cast_spell`
WHERE `raceMask` = 64 AND `spell` = 80653;
