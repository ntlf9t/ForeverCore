-- Complete the observed Forever T0.5 quest variants. Their rewards and quest
-- records were imported, but class masks, links and the active 16012/16013
-- giver IDs were incomplete. Legacy quest starters are removed only where an
-- equivalent Forever quest exists; their turn-ins remain for players already
-- progressing an older copy of the chain.

UPDATE `quest_template_addon`
SET `AllowableClasses` = CASE `ID`
    WHEN 84151 THEN 16 WHEN 84152 THEN 8 WHEN 84153 THEN 256
    WHEN 84163 THEN 1024 WHEN 84164 THEN 4 WHEN 84165 THEN 128
    WHEN 84166 THEN 2 WHEN 84167 THEN 16 WHEN 84168 THEN 8 WHEN 84170 THEN 1
    WHEN 84171 THEN 1024 WHEN 84172 THEN 4 WHEN 84173 THEN 128
    WHEN 84174 THEN 16 WHEN 84175 THEN 8 WHEN 84176 THEN 64
    WHEN 84177 THEN 256 WHEN 84178 THEN 1
    WHEN 84179 THEN 1024 WHEN 84181 THEN 128 WHEN 84182 THEN 2
    WHEN 84183 THEN 16 WHEN 84184 THEN 8 WHEN 84186 THEN 1
    WHEN 84187 THEN 1024 WHEN 84188 THEN 4 WHEN 84189 THEN 128
    WHEN 84190 THEN 16 WHEN 84191 THEN 8 WHEN 84192 THEN 64
    WHEN 84193 THEN 256 WHEN 84194 THEN 1
    WHEN 84202 THEN 1 WHEN 84204 THEN 4 WHEN 84208 THEN 64 WHEN 84210 THEN 1
    ELSE `AllowableClasses`
END
WHERE `ID` IN
(84151,84152,84153,84163,84164,84165,84166,84167,84168,84170,
 84171,84172,84173,84174,84175,84176,84177,84178,
 84179,84181,84182,84183,84184,84186,
 84187,84188,84189,84190,84191,84192,84193,84194,
 84202,84204,84208,84210);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 0, `NextQuestID` = 8922
WHERE `ID` IN (84151,84152,84153);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 0, `NextQuestID` = 8922
WHERE `ID` = 10492;

UPDATE `quest_template_addon`
SET `PrevQuestID` = 8977, `NextQuestID` = 8929
WHERE `ID` IN (84163,84164,84165,84166,84167,84168,84170,97448);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 8978, `NextQuestID` = 8930
WHERE `ID` IN (84171,84172,84173,84174,84175,84176,84177,84178,97412);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 9015, `NextQuestID` = 8960
WHERE `ID` IN (84179,84181,84182,84183,84184,84186,97449);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 9015, `NextQuestID` = 9032
WHERE `ID` IN (84187,84188,84189,84190,84191,84192,84193,84194,97413);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 8997, `NextQuestID` = 0
WHERE `ID` IN (84202,97450);

UPDATE `quest_template_addon`
SET `PrevQuestID` = 8998, `NextQuestID` = 0
WHERE `ID` IN (84204,84208,84210,97414);

-- Keep legacy active quests rewardable by replacing their removed 220xx item
-- IDs with the equivalent Forever reward items and reward packages.
CREATE TEMPORARY TABLE `t05_legacy_reward_map` (
    `StageTitle` varchar(64) NOT NULL,
    `ClassMask` int unsigned NOT NULL,
    `Item1` int unsigned NOT NULL,
    `Item2` int unsigned NOT NULL,
    `Item3` int unsigned NOT NULL,
    `Choice1` int unsigned NOT NULL,
    `Choice2` int unsigned NOT NULL,
    `Choice3` int unsigned NOT NULL,
    `Choice4` int unsigned NOT NULL,
    PRIMARY KEY (`StageTitle`,`ClassMask`)
) ENGINE=InnoDB;

INSERT INTO `t05_legacy_reward_map`
(`StageTitle`,`ClassMask`,`Item1`,`Item2`,`Item3`,`Choice1`,`Choice2`,`Choice3`,`Choice4`) VALUES
('An Earnest Proposition',1024,0,0,0,226775,226782,226788,226796),
('An Earnest Proposition',4,226885,0,0,0,0,0,0),
('An Earnest Proposition',128,226929,0,0,0,0,0,0),
('An Earnest Proposition',2,0,0,0,226970,226977,226985,0),
('An Earnest Proposition',16,0,0,0,226949,226953,0,0),
('An Earnest Proposition',8,226830,0,0,0,0,0,0),
('An Earnest Proposition',64,0,0,0,227001,227009,227017,0),
('An Earnest Proposition',256,226907,0,0,0,0,0,0),
('An Earnest Proposition',1,0,0,0,226863,226865,0,0),
('Just Compensation',1024,0,0,0,227337,227338,227339,227340),
('Just Compensation',4,226883,226888,0,0,0,0,0),
('Just Compensation',128,226930,226934,0,0,0,0,0),
('Just Compensation',2,0,0,0,227343,227344,227345,0),
('Just Compensation',16,0,0,0,227346,227347,0,0),
('Just Compensation',8,226828,226832,0,0,0,0,0),
('Just Compensation',64,0,0,0,227350,227351,227352,0),
('Just Compensation',256,226905,226911,0,0,0,0,0),
('Just Compensation',1,0,0,0,227356,227357,0,0),
('Anthion''s Parting Words',1024,0,0,0,227359,227360,227361,227365),
('Anthion''s Parting Words',4,226881,226882,226884,0,0,0,0),
('Anthion''s Parting Words',128,226931,226933,226936,0,0,0,0),
('Anthion''s Parting Words',2,0,0,0,227368,227369,227370,0),
('Anthion''s Parting Words',16,0,0,0,227371,227372,0,0),
('Anthion''s Parting Words',8,226826,226827,226831,0,0,0,0),
('Anthion''s Parting Words',64,0,0,0,227375,227376,227377,0),
('Anthion''s Parting Words',256,226908,226910,226912,0,0,0,0),
('Anthion''s Parting Words',1,0,0,0,227381,227382,0,0),
('Saving the Best for Last',1024,0,0,0,227383,227384,227385,227387),
('Saving the Best for Last',4,226886,226887,0,0,0,0,0),
('Saving the Best for Last',128,226932,226935,0,0,0,0,0),
('Saving the Best for Last',2,0,0,0,227390,227391,227392,0),
('Saving the Best for Last',16,0,0,0,227393,227394,0,0),
('Saving the Best for Last',8,226825,226829,0,0,0,0,0),
('Saving the Best for Last',64,0,0,0,227397,227398,227399,0),
('Saving the Best for Last',256,226906,226909,0,0,0,0,0),
('Saving the Best for Last',1,0,0,0,227403,227404,0,0);

UPDATE `quest_template`
JOIN `quest_template_addon` ON `quest_template_addon`.`ID` = `quest_template`.`ID`
JOIN `t05_legacy_reward_map`
  ON `t05_legacy_reward_map`.`StageTitle` = `quest_template`.`LogTitle`
 AND `t05_legacy_reward_map`.`ClassMask` = `quest_template_addon`.`AllowableClasses`
SET `quest_template`.`RewardItem1` = `t05_legacy_reward_map`.`Item1`,
    `quest_template`.`RewardAmount1` = IF(`t05_legacy_reward_map`.`Item1` <> 0, 1, 0),
    `quest_template`.`RewardItem2` = `t05_legacy_reward_map`.`Item2`,
    `quest_template`.`RewardAmount2` = IF(`t05_legacy_reward_map`.`Item2` <> 0, 1, 0),
    `quest_template`.`RewardItem3` = `t05_legacy_reward_map`.`Item3`,
    `quest_template`.`RewardAmount3` = IF(`t05_legacy_reward_map`.`Item3` <> 0, 1, 0),
    `quest_template`.`RewardItem4` = 0,
    `quest_template`.`RewardAmount4` = 0,
    `quest_template`.`RewardChoiceItemID1` = `t05_legacy_reward_map`.`Choice1`,
    `quest_template`.`RewardChoiceItemQuantity1` = IF(`t05_legacy_reward_map`.`Choice1` <> 0, 1, 0),
    `quest_template`.`RewardChoiceItemID2` = `t05_legacy_reward_map`.`Choice2`,
    `quest_template`.`RewardChoiceItemQuantity2` = IF(`t05_legacy_reward_map`.`Choice2` <> 0, 1, 0),
    `quest_template`.`RewardChoiceItemID3` = `t05_legacy_reward_map`.`Choice3`,
    `quest_template`.`RewardChoiceItemQuantity3` = IF(`t05_legacy_reward_map`.`Choice3` <> 0, 1, 0),
    `quest_template`.`RewardChoiceItemID4` = `t05_legacy_reward_map`.`Choice4`,
    `quest_template`.`RewardChoiceItemQuantity4` = IF(`t05_legacy_reward_map`.`Choice4` <> 0, 1, 0),
    `quest_template`.`RewardChoiceItemID5` = 0,
    `quest_template`.`RewardChoiceItemQuantity5` = 0,
    `quest_template`.`RewardChoiceItemID6` = 0,
    `quest_template`.`RewardChoiceItemQuantity6` = 0
WHERE `quest_template`.`ID` < 84000;

DROP TEMPORARY TABLE `t05_legacy_reward_map`;

UPDATE `quest_template`
SET `RewardNextQuest` = 8960
WHERE `ID` IN (84179,84181,84182,84183,84184,84186,97449);

UPDATE `quest_template`
SET `RewardNextQuest` = 9032
WHERE `ID` IN (84187,84188,84189,84190,84191,84192,84193,84194,97413);

UPDATE `quest_template`
SET `RewardNextQuest` = 8929
WHERE `ID` = 97448;

-- Route observed live quest variants to the retained vanilla NPC entries.
DELETE FROM `creature_queststarter`
WHERE `quest` IN
(10492,84151,84152,84153,84163,84164,84165,84166,84167,84168,84170,
 84171,84172,84173,84174,84175,84176,84177,84178,
 84179,84181,84182,84183,84184,84186,
 84187,84188,84189,84190,84191,84192,84193,84194,
 84202,84204,84208,84210,97411,97412,97413,97414,97448,97449,97450);
DELETE FROM `creature_questender`
WHERE `quest` IN
(10492,84151,84152,84153,84163,84164,84165,84166,84167,84168,84170,
 84171,84172,84173,84174,84175,84176,84177,84178,
 84179,84181,84182,84183,84184,84186,
 84187,84188,84189,84190,84191,84192,84193,84194,
 84202,84204,84208,84210,97411,97412,97413,97414,97448,97449,97450);

INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES
(16013,10492,71038),(16013,84151,71038),(16013,84152,71038),(16013,84153,71038),
(16013,84163,71038),(16013,84164,71038),(16013,84165,71038),
(16013,84166,71038),(16013,84167,71038),(16013,84168,71038),
(16013,84170,71038),(16013,84202,71038),(16013,97448,71038),
(16013,97450,71038),
(16012,84171,71038),(16012,84172,71038),(16012,84173,71038),
(16012,84174,71038),(16012,84175,71038),(16012,84176,71038),
(16012,84177,71038),(16012,84178,71038),(16012,84204,71038),
(16012,84208,71038),(16012,84210,71038),(16012,97411,71038),
(16012,97412,71038),(16012,97414,71038),
(16016,84179,71038),(16016,84181,71038),(16016,84182,71038),
(16016,84183,71038),(16016,84184,71038),(16016,84186,71038),
(16016,84187,71038),(16016,84188,71038),(16016,84189,71038),
(16016,84190,71038),(16016,84191,71038),(16016,84192,71038),
(16016,84193,71038),(16016,84194,71038),(16016,97413,71038),
(16016,97449,71038);

INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES
(16013,10492,71038),(16013,84151,71038),(16013,84152,71038),(16013,84153,71038),
(16013,84163,71038),(16013,84164,71038),(16013,84165,71038),
(16013,84166,71038),(16013,84167,71038),(16013,84168,71038),
(16013,84170,71038),(16013,84179,71038),(16013,84181,71038),
(16013,84182,71038),(16013,84183,71038),(16013,84184,71038),
(16013,84186,71038),(16013,84202,71038),(16013,97448,71038),
(16013,97449,71038),(16013,97450,71038),
(16012,84171,71038),(16012,84172,71038),(16012,84173,71038),
(16012,84174,71038),(16012,84175,71038),(16012,84176,71038),
(16012,84177,71038),(16012,84178,71038),(16012,84187,71038),
(16012,84188,71038),(16012,84189,71038),(16012,84190,71038),
(16012,84191,71038),(16012,84192,71038),(16012,84193,71038),
(16012,84194,71038),(16012,84204,71038),(16012,84208,71038),
(16012,84210,71038),(16012,97411,71038),(16012,97412,71038),
(16012,97413,71038),(16012,97414,71038);

-- Prefer the Forever reward IDs for new players. Existing active legacy
-- quests can still be turned in because their ender rows are deliberately
-- retained.
DELETE FROM `creature_queststarter`
WHERE `id` = 16013
  AND `quest` IN
  (8909,8910,8911,
   8926,8931,8932,8933,8934,8935,8937,10494,
   8951,8953,8954,8955,8956,8959,10496,
   9006,10498);

DELETE FROM `creature_queststarter`
WHERE `id` = 16012
  AND `quest` IN
  (8927,8938,8939,8940,8941,8942,8943,8944,10495,
   8957,9016,9017,9018,9019,9020,9021,9022,10497,
   9008,9011,9013,10499);

-- Anthion's live variants replace the matching legacy starters globally.
DELETE FROM `creature_queststarter`
WHERE `id` = 16016
  AND `quest` IN
  (8951,8953,8954,8955,8956,8957,8959,
   9016,9017,9018,9019,9020,9021,9022,10496,10497);

UPDATE `creature_template`
SET `npcflag` = `npcflag` | 2
WHERE `entry` IN (16012,16013,16016);
