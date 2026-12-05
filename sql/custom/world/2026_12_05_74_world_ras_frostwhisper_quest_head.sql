-- Deploy with the updated Ras script: only a completed Boon of Life enables loot mode 2.
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`)
SELECT 17179,'classic_spell_ras_boon_of_life' FROM DUAL WHERE NOT EXISTS
    (SELECT 1 FROM `spell_script_names` WHERE `spell_id` = 17179 AND `ScriptName` = 'classic_spell_ras_boon_of_life');

UPDATE `creature_loot_template` SET `LootMode` = 2
WHERE `Entry` = 10508 AND `ItemType` = 0 AND `Item` = 13626 AND `QuestRequired` = 1 AND `LootMode` = 1;

-- Target 0 on a loot condition is the looter, not the transformed boss.
DELETE FROM `conditions`
WHERE `SourceTypeOrReferenceId` = 1 AND `SourceGroup` = 10508 AND `SourceEntry` = 13626
  AND `ConditionTypeOrReference` = 1 AND `ConditionTarget` = 0 AND `ConditionValue1` = 17186;
