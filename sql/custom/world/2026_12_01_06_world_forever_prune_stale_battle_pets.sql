-- Classic 1.60.1.70399: the old Warlords-era world rows contain species that are absent from the current
-- BattlePetSpecies DB2 and hotfixes. Keep only species referenced by this client's current stores.
DELETE FROM `battle_pet_breeds`
WHERE `speciesId` NOT IN (
    39,40,41,42,43,44,45,46,47,49,50,51,52,55,56,57,58,59,64,65,67,68,69,70,72,74,75,77,78,83,
    85,86,87,89,90,92,93,94,95,106,107,111,114,116,117,118,119,120,121,122,124,125,126,127,128,
    130,162,341,342,757,758,1073,1168,1563
);

DELETE FROM `battle_pet_quality`
WHERE `speciesId` NOT IN (
    39,40,41,42,43,44,45,46,47,49,50,51,52,55,56,57,58,59,64,65,67,68,69,70,72,74,75,77,78,83,
    85,86,87,89,90,92,93,94,95,106,107,111,114,116,117,118,119,120,121,122,124,125,126,127,128,
    130,162,341,342,757,758,1073,1168,1563
);
