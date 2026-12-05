-- Riverglades (UiMap 2548, AreaTable 16591). Interactions and sightings:
-- Efficient Games, https://github.com/JIVESCORP/eg-link-output-wowf, CC BY 4.0.
-- Build 71139 reports XY, not home positions, facing or population. Use one representative
-- surface spawn per missing outdoor species, with ground Z from the client's map 0 tiles.
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`spawntimesecs`,`VerifiedBuild`)
SELECT 922110000,256800,0,16591,16685,'0',-7883.3,-3273.3,173.611,300,-1
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=256800 AND `map`=0 AND ABS(`position_x`+7883.3)<50 AND ABS(`position_y`+3273.3)<50);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`spawntimesecs`,`VerifiedBuild`)
SELECT 922110001,270664,0,16591,16736,'0',-8498.8,-3804.6,29.335,300,-1
WHERE NOT EXISTS (SELECT 1 FROM `creature` WHERE `id`=270664 AND `map`=0 AND ABS(`position_x`+8498.8)<50 AND ABS(`position_y`+3804.6)<50);

-- Three observed Venomweb Spitter loot windows: three mandibles and one spider meat.
UPDATE `creature_template_difficulty` SET `LootID`=270664 WHERE `Entry`=270664 AND `DifficultyID`=0 AND `LootID`=0;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 270664,0,v.item,v.chance,0,1,0,1,1,v.comment FROM
    (SELECT 4585 AS item,100 AS chance,'Venomweb Spitter - EG Link 3/3' AS comment
     UNION ALL SELECT 12205,33.3333,'Venomweb Spitter - EG Link 1/3') v
WHERE NOT EXISTS (SELECT 1 FROM `creature_loot_template` WHERE `Entry`=270664 AND `ItemType`=0 AND `Item`=v.item);

-- A separate wanted notice offered 95912 at Farholde. Keep the older cached
-- starter on 645166 as well; a single interaction does not disprove it.
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`)
SELECT 922110000,707245,0,16591,16724,'0',-9090.3,-5089.1,39.813,1,120,255,1,-1
WHERE NOT EXISTS (SELECT 1 FROM `gameobject` WHERE `id`=707245 AND `map`=0 AND ABS(`position_x`+9090.3)<30 AND ABS(`position_y`+5089.1)<30);
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`)
SELECT 707245,95912,71139 WHERE NOT EXISTS (SELECT 1 FROM `gameobject_queststarter` WHERE `id`=707245 AND `quest`=95912);
UPDATE `gameobject_template` SET `name`='Wanted'
WHERE `entry`=707245 AND `name`='通缉' AND EXISTS
    (SELECT 1 FROM `gameobject_template_locale` WHERE `entry`=707245 AND `locale`='zhCN' AND `name`='通缉');

-- ItemSparse: Komuk's Warmaul itself starts the quest. QuestRequired would
-- hide the maul from the very players who need it to accept the quest.
UPDATE `creature_loot_template` SET `QuestRequired`=0
WHERE `Entry`=259056 AND `ItemType`=0 AND `Item`=266889 AND `QuestRequired`=1;

-- The recruitment script awards 260417 on interaction, not on a miner's death.
UPDATE `creature_template` SET `KillCredit1`=0
WHERE `entry`=260995 AND `KillCredit1`=260417 AND `ScriptName`='classic_npc_forever_riverglades_ogre_miner';

-- A swatted paletusk despawns via linked event 1. Do not award credit a
-- second time if another hit arrives during that one-second delay.
UPDATE `smart_scripts` SET `event_param3`=2000,`event_param4`=2000
WHERE `entryorguid`=258331 AND `source_type`=0 AND `id`=0 AND `link`=1
  AND `event_type`=8 AND `event_param1`=1289718 AND `action_type`=33 AND `action_param1`=266883
  AND `event_param3`=0 AND `event_param4`=0;

-- Foreman's Plight: the original migration inferred a Farholde reward.
-- The 71139 quest record contains XP but no reputation slot.
UPDATE `quest_template`
SET `RewardFactionID1`=0,`RewardFactionValue1`=0,`RewardFactionCapIn1`=0
WHERE `ID`=95943 AND `QuestSortID`=16591 AND `RewardFactionID1`=2826
  AND `RewardFactionValue1`=3 AND `RewardFactionOverride1`=0;

-- Build 70888: all 68 catches at one Powderfuse Port location (-8220.4,-5768.7).
-- Do not mix in the 71037 sample (many locations, including fishing pools).
-- One catch per successful roll; the zero-chance group member takes the remainder.
INSERT INTO `fishing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 16727,0,v.item,IF(v.item=6362,0,16.1765),0,1,1,1,1,'Powderfuse Port - EG Link 68 catches' FROM
    (SELECT 4603 AS item UNION ALL SELECT 6358 UNION ALL SELECT 6359 UNION ALL SELECT 6362) v
WHERE NOT EXISTS (SELECT 1 FROM `fishing_loot_template` WHERE `Entry`=16727 AND `ItemType`=0 AND `Item`=v.item);
-- Preserve the realm bonus roll previously inherited from the default zone.
INSERT INTO `fishing_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
SELECT 16727,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`
FROM `fishing_loot_template` WHERE `Entry`=1 AND `Item`=9902010 AND NOT EXISTS
    (SELECT 1 FROM `fishing_loot_template` WHERE `Entry`=16727 AND `Item`=9902010);
