-- WoW Forever: restore the 77 Mount Hyjal quests present on Wowhead that are absent from world.quest_template.
-- Quest facts are from the cited WoW Forever 1.60.1 live snapshots (71139, with 96978 from 71091); starts, ends and
-- series facts were cross-checked against Wowhead's 158-quest Mount Hyjal listing and quest pages.
-- Direct-chain relation inferences are limited to an objective/turn-in naming the same live NPC, or a verified next-quest chain.
-- Safe to run again: rows are replaced by their primary quest/objective keys.

START TRANSACTION;

-- Quest IDs: 93848,90647,93269,96931,96322,92169,92833,96321,93510,96558,99670,96550,92102,92446,92009,92328,92329,96930,92101,96561,95769,96964,97010,96939,92591,96494,93551,92959,96435,93747,95316,93567,92592,91698,92016,97009,96301,96303,96676,90854,93584,92609,92094,96999,96559,96529,96003,92702,97007,92189,93617,94504,93383,95027,96252,96077,90750,92014,96957,96992,92449,92015,92064,92593,97006,93828,96978,91688,95248,96833,95108,94782,91881,92147,96025,95218,92521

-- 93848: Work Well Done
DELETE FROM `quest_template` WHERE `ID`=93848;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93848,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275739,1,0,275740,1,0,275741,1,0,275736,1,0,275737,1,0,0,0,0,2765,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Work Well Done','Return to Ketharas and inform him of what occurred at the Summit of Eternity.','The magic that Ketharas was able to craft to counteract this threat was vital to this victory. Our druids should be able to replicate the magic and use it to dispel the wards empowering the Blackthorne Pact at scale.



You should go back to Ketharas and let him know what transpired here. Tell him that he has the thanks of the Guardians of Hyjal and the Cenarion Circle. He should know that he is always welcome amongst us should he desire a place alongside his fellow druids once again.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93848;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93848,92833,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93848; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93848,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93848; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93848,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=93848;
DELETE FROM `quest_objectives` WHERE `QuestID`=93848;
DELETE FROM `creature_queststarter` WHERE `quest`=93848; DELETE FROM `gameobject_queststarter` WHERE `quest`=93848;
DELETE FROM `creature_questender` WHERE `quest`=93848; DELETE FROM `gameobject_questender` WHERE `quest`=93848;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,93848,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93848,0);

-- 90647: The Staff of the Mountain
DELETE FROM `quest_template` WHERE `ID`=90647;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (90647,2,616,0,92169,5,1.0,0,1,0,267079,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Staff of the Mountain','Bring the Staff of the Mountain to Tiala Whitemane at the Summit of Eternity.','With all of the ingredients you assembled I was able infuse the staff you recovered with a new magic. You should now be able to bring this to bear to counteract the magic of the Wild Gods that Ve''han has so brazenly stolen.



We will need to test it, however. Bring this to the druid known as Tiala Whitemane at the Summit of Eternity. She may be able to help.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=90647;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (90647,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=90647; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (90647,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=90647; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (90647,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=90647; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (90647,17719,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=90647;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480565,90647,1,0,3,267079,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=90647; DELETE FROM `gameobject_queststarter` WHERE `quest`=90647;
DELETE FROM `creature_questender` WHERE `quest`=90647; DELETE FROM `gameobject_questender` WHERE `quest`=90647;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,90647,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,90647,0);

-- 93269: Top of the Post
DELETE FROM `quest_template` WHERE `ID`=93269;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93269,2,616,0,0,1,1.0,0,1,0,257809,36700160,0,0,0,18446744073709551615,260307,1,260308,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Top of the Post','Take mail from Everlook up to Innkeeper Sebelia on the summit of Mount Hyjal.','Now that you''ve recovered all the mail, you can take it all back with you to Mount Hyjal!



Should be no problem, right?','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93269;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93269,93406,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93269; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93269,58,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93269; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93269,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=93269;
DELETE FROM `quest_objectives` WHERE `QuestID`=93269;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473280,93269,1,0,1,257809,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93269; DELETE FROM `gameobject_queststarter` WHERE `quest`=93269;
DELETE FROM `creature_questender` WHERE `quest`=93269; DELETE FROM `gameobject_questender` WHERE `quest`=93269;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (11118,93269,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (243815,93269,0);

-- 96931: Heading Up the Mountain
DELETE FROM `quest_template` WHERE `ID`=96931;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96931,2,616,0,92335,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Heading Up the Mountain','Touch the Crow Effigy on the bridge overlooking the Cradle of Tranquility to call the Wild God, Jereman.','Listen, dirtwalker. I am, of course, known for my intellect and wit but there is one that is even more majestic and powerful than I.



Naturally, I am speaking of cleverest, most cunning, and comely of the Wild Gods, Jereman! Every bird knows her name, and she is wise beyond her wingspan. She certainly will know what is needed for that oldstone''s magic.



She nests up in what you dirtwalkers call the Cradle of Tranquility. Touch the crow effigy on the old bridge and she may appear!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96931;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96931,96930,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96931; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96931,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96931; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96931,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96931;
DELETE FROM `quest_objectives` WHERE `QuestID`=96931;
DELETE FROM `creature_queststarter` WHERE `quest`=96931; DELETE FROM `gameobject_queststarter` WHERE `quest`=96931;
DELETE FROM `creature_questender` WHERE `quest`=96931; DELETE FROM `gameobject_questender` WHERE `quest`=96931;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96931,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96931,0);

-- 96322: A Revenge Now Bitter
DELETE FROM `quest_template` WHERE `ID`=96322;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96322,2,616,0,0,6,1.0,0,1,0,0,34603016,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275837,1,0,275838,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Revenge Now Bitter','Speak to Felflick.','You know, for a mortal I''m impressed with how easily you follow orders.



You just went in there and killed all of those people without batting an eye!



Ahhhh... but now it''s time for YOUR end of the deal, ''friend''. I''ve helped you dismantle the moronic Ashen Reign, take out their leaders and cripple their operations here.



I think I''ve earned my freedom.



<Felflick''s eyes glimmer in anticipation.>','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96322;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96322,96255,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96322; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96322,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96322; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96322,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96322;
DELETE FROM `quest_objectives` WHERE `QuestID`=96322;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472838,96322,0,0,0,264707,1,0,0,0,0,1,'Decide What to do with Felflick',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96322; DELETE FROM `gameobject_queststarter` WHERE `quest`=96322;
DELETE FROM `creature_questender` WHERE `quest`=96322; DELETE FROM `gameobject_questender` WHERE `quest`=96322;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263757,96322,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96322,0);

-- 92169: Paying Back the Pact
DELETE FROM `quest_template` WHERE `ID`=92169;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92169,2,616,1,92833,6,1.0,0,1,0,267079,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2765,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Paying Back the Pact','Use the Staff of the Mountain on $1oa  members of the Blackthorne Pact on the Summit of Eternity to remove their wards and then kill them.','The Blackthorne Pact. That''s what they call themselves. Apostate druids that have taken over Hyjal Summit. Violent, and extremist. They blame Malfurion Stormrage for robbing them of their immortality, and have sworn to reclaim the power that they were forced to relinquish. I did not understand the magic that empowered them before, but it''s becoming clear now.



Take the staff, use it on the Blackthorne druids around the mountain. It should respond to and dispel the wards protecting them.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92169;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92169,90647,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92169; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92169,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92169; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92169,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=92169; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92169,31769,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=92169;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480575,92169,21,0,1,7386,10,0,0,0,0,1,'Slay Blackthorne Pact Members',71139),(480576,92169,14,1,2,236501,1,0,0,0,0,1,'Test the Staff of the Mountain',71139),(480577,92169,1,2,0,267079,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92169; DELETE FROM `gameobject_queststarter` WHERE `quest`=92169;
DELETE FROM `creature_questender` WHERE `quest`=92169; DELETE FROM `gameobject_questender` WHERE `quest`=92169;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,92169,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,92169,0);

-- 92833: Ve'han's Fall
DELETE FROM `quest_template` WHERE `ID`=92833;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92833,2,616,1,93848,6,1.0,0,1,0,267079,3145728,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,267079,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2765,6,0,0,609,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Ve''han''s Fall','Use the Staff of the Mountain to strip Ve''han Talongrasp of his stolen power, then destroy him.','Ve''han now claims the Nordrassil Lodge, under the boughs of the great tree, as his lair. It is time for us to put this magic to the ultimate test.



Take the staff and bring it to bear against Ve''han. Dispel the magic protecting him and bring him to justice!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92833;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92833,92169,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92833; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92833,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92833; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92833,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=92833; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92833,33900,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=92833;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (470343,92833,0,0,5,260674,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92833; DELETE FROM `gameobject_queststarter` WHERE `quest`=92833;
DELETE FROM `creature_questender` WHERE `quest`=92833; DELETE FROM `gameobject_questender` WHERE `quest`=92833;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,92833,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,92833,0);

-- 96321: The Dying God
DELETE FROM `quest_template` WHERE `ID`=96321;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96321,2,616,0,96131,1,1.0,0,1,0,273845,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Dying God','Find someone on Mount Hyjal who may be interested in the Faintly Glowing Staff.','I... don''t have much time, mortal. You must take this staff, a branch of the world tree... corrupted... wrong. I carried it here...



The Wild Gods... they must know. Take it to her. The... crow...



<The dying Wild God grows still and his eyes stare blankly ahead. What little is left of his corporeal form seems to break apart and drift away. There is a faintly glowing branch on the ground, with a sickly green crystal affixed to its head.>','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96321;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96321,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96321; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96321,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96321; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96321,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96321;
DELETE FROM `quest_objectives` WHERE `QuestID`=96321;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (480570,96321,1,0,0,273845,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96321; DELETE FROM `gameobject_queststarter` WHERE `quest`=96321;
DELETE FROM `creature_questender` WHERE `quest`=96321; DELETE FROM `gameobject_questender` WHERE `quest`=96321;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (278305,96321,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96321,0);

-- 93510: Wake Memories
DELETE FROM `quest_template` WHERE `ID`=93510;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93510,2,616,0,0,5,1.0,0,1,0,274795,35783168,0,0,0,4294967381,0,0,0,0,0,0,0,0,274795,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Wake Memories','Find the anchor on Lake Everstill the War Veteran remembers from childhood.','It''s a heavy thing to stand in Hyjal, where so many companions met their unnatural ends. The land itself echoes with grief. Craters filled with ash, memories too bitter to forget.



Yet you carry a spark from the Eastern Kingdoms, a warmth that defies this gloom! My childhood friend Tobin enlisted alongside me, and though I hold hope, I fear for what remains of his soul.



We''d spend afternoons skipping stones as kids across Lake Everstill in Redridge. Look for a shoreline anchor, and honor our pastime?','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93510;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93510,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93510; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93510,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93510; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93510,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=93510;
DELETE FROM `quest_objectives` WHERE `QuestID`=93510;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477676,93510,1,0,0,274795,1,0,0,0,0,1,NULL,71139),(477683,93510,19,1,1,40407,0,0,0,0,0,1,'Tobin''s spot on Lake Everstill visited',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93510; DELETE FROM `gameobject_queststarter` WHERE `quest`=93510;
DELETE FROM `creature_questender` WHERE `quest`=93510; DELETE FROM `gameobject_questender` WHERE `quest`=93510;
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (654126,93510,0);
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255038,93510,0);

-- 96558: Soldier's Solace
DELETE FROM `quest_template` WHERE `ID`=96558;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96558,2,616,1,0,6,1.0,0,1,0,0,35651584,0,0,0,18446744073709551615,274800,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,274383,1,0,274386,1,0,274384,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Soldier''s Solace','Recover the Battle Cache buried on Mount Hyjal.','Beneath the shattered stones of that watchtower lies a cache we buried in haste, when the world was starting to burn. What little we carried from Hyjal rests there still. Take it--you have earned that much.



The pull is increasing... the mountain no longer holds me as it once did. I am unsure if we will ever speak again.



Because of you, I remember who I was, and who we were. Go with my thanks, and let this spirit finally be at peace.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96558;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96558,93567,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96558; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96558,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96558; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96558,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=96558;
DELETE FROM `quest_objectives` WHERE `QuestID`=96558;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473570,96558,0,0,4,255691,1,0,0,0,0,1,'Spirits put to rest',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96558; DELETE FROM `gameobject_queststarter` WHERE `quest`=96558;
DELETE FROM `creature_questender` WHERE `quest`=96558; DELETE FROM `gameobject_questender` WHERE `quest`=96558;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,96558,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,96558,0);

-- 99670: Return to Jereman
DELETE FROM `quest_template` WHERE `ID`=99670;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (99670,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275738,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2765,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Return to Jereman','Return to Jereman at the Cradle of Tranquility.','Jereman is fortunate to be alive. It sounds like she fled from the lodge in quite the hurry, no doubt thrilled to be freed from her predicament. 



She will wish to speak with you. Go, find her.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=99670;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (99670,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=99670; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (99670,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=99670; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (99670,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=99670;
DELETE FROM `quest_objectives` WHERE `QuestID`=99670;
DELETE FROM `creature_queststarter` WHERE `quest`=99670; DELETE FROM `gameobject_queststarter` WHERE `quest`=99670;
DELETE FROM `creature_questender` WHERE `quest`=99670; DELETE FROM `gameobject_questender` WHERE `quest`=99670;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (40833,99670,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,99670,0);

-- 96550: Battle Recall
DELETE FROM `quest_template` WHERE `ID`=96550;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96550,2,616,0,0,2,1.0,0,1,0,274795,33554432,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Battle Recall','Use the Embroidered Scabbard to speak with the war veteran and hear his story at the overlook in Elderwild.','The aged scabbard is embellished with carved designs and markings. This matches the description spoken by the war veteran. A dramatic view of the land below is a breathtaking sight.



Perhaps simply holding the scabbard in your hand while remembering the veteran''s words will beckon the spirit to this memory.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96550;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96550,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96550; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96550,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96550; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96550,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96550;
DELETE FROM `quest_objectives` WHERE `QuestID`=96550;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473552,96550,0,0,0,255038,1,0,0,0,0,1,'War Veteran''s story told',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96550; DELETE FROM `gameobject_queststarter` WHERE `quest`=96550;
DELETE FROM `creature_questender` WHERE `quest`=96550; DELETE FROM `gameobject_questender` WHERE `quest`=96550;
INSERT INTO `gameobject_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (654121,96550,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255038,96550,0);

-- 92102: Praise
DELETE FROM `quest_template` WHERE `ID`=92102;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92102,2,616,0,93567,5,1.0,0,1,0,274795,35783168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,274795,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Praise','Use the Embroidered Scabbard to meet the Veteran of the Third War in Mount Hyjal near the broken cannon in Mourning''s Rest.','Going so far out of your way solely for the fading wishes of a lost soul--thank you, $n. The presence of a hand contemplating the carvings, with the fragments of history that you know so far, was enough to bring me here. My presence, now, is tied to the strongest bond with the still-living.



I beat Tobin to the salt flats, and he smoked me on the raceway. 



I recall clearer now. Meet me in Mourning''s Rest--the site of our last battle--next to the broken cannon near the destroyed tower on the cliff.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92102;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92102,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92102; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92102,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92102; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92102,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=92102;
DELETE FROM `quest_objectives` WHERE `QuestID`=92102;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477644,92102,1,0,0,274795,1,0,0,0,0,1,NULL,71139),(477684,92102,3,1,1,265375,1,0,0,0,0,1,'Veteran of the Third War met in Mount Hyjal',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92102; DELETE FROM `gameobject_queststarter` WHERE `quest`=92102;
DELETE FROM `creature_questender` WHERE `quest`=92102; DELETE FROM `gameobject_questender` WHERE `quest`=92102;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255191,92102,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,92102,0);

-- 92446: Head Scratcher
DELETE FROM `quest_template` WHERE `ID`=92446;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92446,2,616,1,0,6,1.0,0,1,0,251780,36700160,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,281586,1,0,281587,1,0,281588,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Head Scratcher','Take the rabbit carcass into the woods to the south, lure out Head Scratcher, defeat him, and bring his claws back to Zet''gan.','South of here, among da forests where I sometimes hunt, dere is a great and cunning bear. We call him Head Scratcher, as his paws have caught more dan one unsuspecting villager. He ambushes hunters who are returning with prey, striking da heads by surprise and knocking dem unconscious, then stealing da catch and running back into da forest.



He is wise to me, he knows dat I track him. But he may not know your scent yet.



Take dis carcass and lure him out. Finish him and bring back his claws.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92446;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92446,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92446; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92446,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92446; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92446,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=92446;
DELETE FROM `quest_objectives` WHERE `QuestID`=92446;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (464725,92446,1,0,0,251781,1,0,0,0,0,1,NULL,71139),(473412,92446,1,1,1,251780,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92446; DELETE FROM `gameobject_queststarter` WHERE `quest`=92446;
DELETE FROM `creature_questender` WHERE `quest`=92446; DELETE FROM `gameobject_questender` WHERE `quest`=92446;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92446,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92446,0);

-- 92009: Crate Expectations
DELETE FROM `quest_template` WHERE `ID`=92009;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92009,2,616,0,92011,5,1.0,0,1,0,250725,0,0,0,7200,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Crate Expectations','Gently transport the crate of parts and baubles to Kaylaena Springwhisper in Mount Hyjal.','There''s something you should know about this order. There''s a few inverted mana cells padded as well as I could at the bottom of the box. The cells have a tendency to discharge when they get bumped, and when not stabilized in time. It takes about two hours for the contents to fizzle.



Kaylaena will know what to do when she receives them, but I suggest going slow if you''re going to ride saddled up Mount Hyjal.



If you need a refill, come back and I''ll top off the canisters. Be careful, you know?','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92009;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92009,92008,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92009; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92009,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92009; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92009,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92009; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92009,14500,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=92009;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463923,92009,19,0,1,39304,0,0,0,0,0,1,'Shipment delivered to Mount Hyjal before it expires',71139),(464541,92009,1,1,0,250725,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92009; DELETE FROM `gameobject_queststarter` WHERE `quest`=92009;
DELETE FROM `creature_questender` WHERE `quest`=92009; DELETE FROM `gameobject_questender` WHERE `quest`=92009;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (228216,92009,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92009,0);

-- 92328: Siegecraft
DELETE FROM `quest_template` WHERE `ID`=92328;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92328,2,616,0,92329,2,1.0,0,1,0,0,2097408,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Siegecraft','Turn the two gears and connect the two battery terminals on both sides of Kaylaena''s Glaive Thrower.','With the extra supplies you brought back, I have enough materials on hand to finish up Yaely''s original plans for this Glaive Thrower. I''ve been fixing this thing up for the past... well, it feels like forever!



If you can help me out and be a second pair of hands, it''d make this whole project go a lot faster! I can walk you through it, most of the hard stuff should be out of the way... 



<Kaylaena crosses her fingers.>



The driving system and the energy cells powering it are nearly set up.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92328;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92328,92011,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92328; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92328,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92328; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92328,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92328;
DELETE FROM `quest_objectives` WHERE `QuestID`=92328;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (464410,92328,0,0,1,251340,1,0,0,0,0,1,'Battery cables connected',71139),(475063,92328,0,1,0,267917,1,0,0,0,0,1,'Left and right gears adjusted',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92328; DELETE FROM `gameobject_queststarter` WHERE `quest`=92328;
DELETE FROM `creature_questender` WHERE `quest`=92328; DELETE FROM `gameobject_questender` WHERE `quest`=92328;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92328,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92328,0);

-- 92329: Drum Up Trouble
DELETE FROM `quest_template` WHERE `ID`=92329;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92329,2,616,1,0,6,1.0,0,1,0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275701,1,0,275700,1,0,275698,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Drum Up Trouble','Walk to the ridge south of Kaylaena''s workshop and find a way to make a loud distracting commotion to draw the chimaera Ghansurok in range to be attacked.','There is a fel chimaera terrorizing beasts and travelers along hills. It is known to the Cenarion Circle as Ghansurok. I''ll handle the aim and firing of the glaive thrower. Go to that drum by the cliff side. Let''s see this blight driven from the mountain for good.



I''ll only have a chance of shooting it down if you can draw its attention. Once you have the beast by the ridge, find some place to hide!



Yes, I promise I have a full bag of maple seeds!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92329;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92329,92328,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92329; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92329,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92329; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92329,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=92329;
DELETE FROM `quest_objectives` WHERE `QuestID`=92329;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (464808,92329,0,0,0,251488,1,0,0,0,0,1,'Ghansurok drawn towards the Glaive Thrower',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92329; DELETE FROM `gameobject_queststarter` WHERE `quest`=92329;
DELETE FROM `creature_questender` WHERE `quest`=92329; DELETE FROM `gameobject_questender` WHERE `quest`=92329;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92329,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249235,92329,0);

-- 96930: The Capricious Corvid
DELETE FROM `quest_template` WHERE `ID`=96930;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96930,2,616,0,96931,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Capricious Corvid','Return to the Curious Crow.','We need powerful magic indeed to counter the strength that Ve''han Talongrasp now commands. The staff Velician snatched might just be the key.



My powers as a druid are not what they once were. We will need aid from the divine denizens of the mountain in order to stop this evil.



Return to the crow you met up the mountain. She is wise but the spirits of the wilds are ever-capricious, even in the face of dire threats. She may be challenging, but we will need her help.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96930;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96930,93773,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96930; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96930,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96930; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96930,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96930;
DELETE FROM `quest_objectives` WHERE `QuestID`=96930;
DELETE FROM `creature_queststarter` WHERE `quest`=96930; DELETE FROM `gameobject_queststarter` WHERE `quest`=96930;
DELETE FROM `creature_questender` WHERE `quest`=96930; DELETE FROM `gameobject_questender` WHERE `quest`=96930;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,96930,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,96930,0);

-- 92101: Lifted by Legacy
DELETE FROM `quest_template` WHERE `ID`=92101;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92101,2,616,0,0,5,1.0,0,1,0,274795,35782656,0,0,0,8589934762,0,0,0,0,0,0,0,0,274795,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Lifted by Legacy','Find the Veteran of the Third War''s markings of significance on the Great Lift.','Hyjal is difficult to bear. Nightmares and murderous memories linger among the craters.



But you carry warmth from Kalimdor within you! My friend Tobin also enlisted and joined up with me, but I fear the worst for his soul. 



The Alliance company gave us steeds to break in and bond with for our upcoming deployment. We took them on a joy ride through the Barrens. Carved our names into the bottom of the Great Lift in Thousand Needles.



See if the marks remain? It will bring ease to a weary soul.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92101;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92101,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92101; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92101,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92101; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92101,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=92101; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92101,17050,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=92101;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466710,92101,19,0,0,40396,0,0,0,0,0,1,'Tobin''s spot visited',71139),(477675,92101,1,1,1,274795,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92101; DELETE FROM `gameobject_queststarter` WHERE `quest`=92101;
DELETE FROM `creature_questender` WHERE `quest`=92101; DELETE FROM `gameobject_questender` WHERE `quest`=92101;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255038,92101,0);
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (652438,92101,0);

-- 96561: Last Wishes
DELETE FROM `quest_template` WHERE `ID`=96561;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96561,2,616,0,0,3,1.0,0,1,0,274795,35651584,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Last Wishes','Find the fishing pond near the destroyed Alliance lumbermill in the Cradle of Tranquility.','<You unfold the simple parchment.>



To my Rowdy Redridge Rebels,



The lumberjacks here say the gulpers in that pond are biting like they''re racing each other to the bait. Good fish, better eating. After this war is over, we''re due an angling competition between friends.



The setting is simple: we stand on the center island and fish till the sun slips behind Hyjal''s highest peak.



Whoever catches the most, doesn''t have to gut ''em for our dinner!



-- Tobin --','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96561;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96561,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96561; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96561,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96561; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96561,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=96561;
DELETE FROM `quest_objectives` WHERE `QuestID`=96561;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473578,96561,1,0,0,274795,1,0,0,0,0,1,NULL,71139),(473579,96561,1,1,1,274800,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96561; DELETE FROM `gameobject_queststarter` WHERE `quest`=96561;
DELETE FROM `creature_questender` WHERE `quest`=96561; DELETE FROM `gameobject_questender` WHERE `quest`=96561;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,96561,0);

-- 95769: Threading a Solution
DELETE FROM `quest_template` WHERE `ID`=95769;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95769,2,616,0,0,3,1.0,0,1,0,0,3145736,0,0,0,12261800583900083122,274721,1,254124,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Threading a Solution','Bring $1oa Bolts of Runecloth to Mez''dan in Elderwild on Mount Hyjal.','Every day be a challenge when you living rough like we do! Takes a toll on your tools, your clothes, your whole life. Good thing it can''t take our spirit!



We be really hurting from our clothes and blankets wearing out. You do some tailoring, right? So maybe you can bring me some Bolts of Runecloth and I can fix a few holes?','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95769;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95769,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95769; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95769,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95769; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95769,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=95769;
DELETE FROM `quest_objectives` WHERE `QuestID`=95769;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473438,95769,1,0,0,14048,6,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95769; DELETE FROM `gameobject_queststarter` WHERE `quest`=95769;
DELETE FROM `creature_questender` WHERE `quest`=95769; DELETE FROM `gameobject_questender` WHERE `quest`=95769;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265788,95769,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265788,95769,0);

-- 96964: A Clever Creature
DELETE FROM `quest_template` WHERE `ID`=96964;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96964,2,616,0,92335,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Clever Creature','Speak to the Wild God Renalard.','If the hermit truly wants his little gambit to leave the nest and fly, it will likely need a potent energy source. One that can sustain itself without collapse.

<Jereman looks to the sky and clacks her beak together as she considers.>

Ah, yes. I know just the clever creature we can consult. Go north into the area you mortals refer to as Dae''gun, the one with the demons, and seek out the fox Wild God Renalard. I believe he will have a solution to our little puzzle.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96964;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96964,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96964; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96964,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96964; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96964,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=96964;
DELETE FROM `quest_objectives` WHERE `QuestID`=96964;
DELETE FROM `creature_queststarter` WHERE `quest`=96964; DELETE FROM `gameobject_queststarter` WHERE `quest`=96964;
DELETE FROM `creature_questender` WHERE `quest`=96964; DELETE FROM `gameobject_questender` WHERE `quest`=96964;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96964,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (259695,96964,0);

-- 97010: Blind Vengeance
DELETE FROM `quest_template` WHERE `ID`=97010;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97010,2,616,0,0,3,1.0,0,1,0,276145,35651584,0,0,0,18446744073709551615,276337,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Blind Vengeance','Climb to the top of the Horde Mage Tower and throw an Explosive Runeshard to signal for Maerion Thaelemaches to launch his attack on the demons.','The rune-etched shards are prepared. Dropped from high enough, they''ll shatter upon impact, ripping through armor and demon flesh.



There''s a tower overlooking this wasteland. It will give us the height we need.



We climb. I''ll keep to the shadows and guard your flank.



When we reach the top, signal me by making the first throw. I''ll bring ruin down on them.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97010;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97010,97009,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97010; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97010,59,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97010; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97010,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=97010;
DELETE FROM `quest_objectives` WHERE `QuestID`=97010;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474771,97010,0,0,0,267462,1,0,0,0,0,1,'Explosive Runeshards detonated',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97010; DELETE FROM `gameobject_queststarter` WHERE `quest`=97010;
DELETE FROM `creature_questender` WHERE `quest`=97010; DELETE FROM `gameobject_questender` WHERE `quest`=97010;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97010,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97010,0);

-- 96939: The Balance of Life and Death
DELETE FROM `quest_template` WHERE `ID`=96939;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96939,2,616,0,92317,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Balance of Life and Death','Speak to the Wild God, Marrosis.','I believe one of my good friends may have an idea for an additional source of power for Ketharas''s gambit.



He is close friend, of course, and he will be thrilled to lend his aid to an agent of my will such as yourself!



You can find that old stinkfeather in the area south of here that is crawling with undead. Mourning''s Rest I think you mortals call it?



Make sure you mention that I sent you! He will LOVE that... most certainly!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96939;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96939,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96939; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96939,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96939; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96939,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96939;
DELETE FROM `quest_objectives` WHERE `QuestID`=96939;
DELETE FROM `creature_queststarter` WHERE `quest`=96939; DELETE FROM `gameobject_queststarter` WHERE `quest`=96939;
DELETE FROM `creature_questender` WHERE `quest`=96939; DELETE FROM `gameobject_questender` WHERE `quest`=96939;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96939,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96939,0);

-- 92591: Final Death
DELETE FROM `quest_template` WHERE `ID`=92591;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92591,2,616,0,0,5,1.0,0,1,0,274411,36700160,0,0,0,6130900294268439629,275347,1,0,0,0,0,0,0,274411,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Final Death','Use the Survivor''s Torch on the Bone Pile, then collect the Reanimator''s Amulet.','We''ve tried to escape the mountain, but our attempts have always been thwarted by the Scourge. A powerful lich reanimates the remains of those we destroy and sends them against us again. So long as that lich endures, we''ll never be safe.



The lich has a pile of bones from which it rebuilds skeletons. Take this torch and set fire to the bone pile in the ruins. The lich will be sure to respond.



Bring me its amulet, so that we may destroy it and be rid of the lich for good.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92591;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92591,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92591; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92591,59,57,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92591; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92591,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=92591;
DELETE FROM `quest_objectives` WHERE `QuestID`=92591;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465179,92591,1,0,0,268573,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92591; DELETE FROM `gameobject_queststarter` WHERE `quest`=92591;
DELETE FROM `creature_questender` WHERE `quest`=92591; DELETE FROM `gameobject_questender` WHERE `quest`=92591;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92591,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92591,0);

-- 96494: Gathering Storm
DELETE FROM `quest_template` WHERE `ID`=96494;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96494,2,616,0,96529,1,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gathering Storm','Find the Blackthorne reinforcement point at the entrance to Hyjal Summit.','With the perimeter scouted, you''ve proven useful and trustworthy enough to bring into the fold.



I''m here representing SI:7''s efforts to gain crucial information important to the Alliance. Not just anyone is privy to this knowledge. Mind your discretion.



A druidic cult known as the Blackthorne Pact has taken root nearby, operating in service to something they call the Wild King.



Find the domain of this "Wild King" and mark it. Then we can report back to Stormwind with certainty.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96494;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96494,92593,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96494; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96494,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96494; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96494,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=96494;
DELETE FROM `quest_objectives` WHERE `QuestID`=96494;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473490,96494,19,0,0,42910,0,0,0,0,0,1,'Find the entrance to Hyjal Summit',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96494; DELETE FROM `gameobject_queststarter` WHERE `quest`=96494;
DELETE FROM `creature_questender` WHERE `quest`=96494; DELETE FROM `gameobject_questender` WHERE `quest`=96494;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,96494,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,96494,0);

-- 93551: Praise
DELETE FROM `quest_template` WHERE `ID`=93551;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93551,2,616,0,93567,5,1.0,0,1,0,274795,35783168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,274795,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Praise','Use the Embroidered Scabbard to meet the Veteran of the Third War in Mount Hyjal near the broken cannon in Mourning''s Rest.','You went out of your way for the fading wishes of a lost soul--thank you, $n. The sight of another spirit at the lake, thinking of two friends competing to see who can throw further--it''s enough to draw me to this moment. Presence clings to the strongest bond with the living.



We never did skip a rock from one side to the other... 



<The ghost gazes across the lake.>



I recall. Meet me in Mourning''s Rest--the site of our last battle--next to the broken cannon near the destroyed tower on the cliff.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93551;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93551,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93551; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93551,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93551; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93551,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=93551;
DELETE FROM `quest_objectives` WHERE `QuestID`=93551;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (477682,93551,3,0,0,265375,1,0,0,0,0,1,'Veteran of the Third War met in Mount Hyjal',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93551; DELETE FROM `gameobject_queststarter` WHERE `quest`=93551;
DELETE FROM `creature_questender` WHERE `quest`=93551; DELETE FROM `gameobject_questender` WHERE `quest`=93551;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255038,93551,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,93551,0);

-- 92959: The Dying Ancients
DELETE FROM `quest_template` WHERE `ID`=92959;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92959,2,616,1,0,6,1.0,0,1,0,248975,36700160,0,0,0,18446744073709551615,276754,1,0,0,0,0,0,0,248975,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Dying Ancients','Hunt down and destroy the corrupted ancient Sunderbark, then plant a seed in his remains.','This corruption... seeps into my limbs, my roots. I am not the only one. Other ancients... have felt this corruption as well.



One of my oldest friends... Sunderbark... the corruption has broken him, made him a creature of rage and pain. It is... too late to save him, now.



Go to the corrupted pool to the east... strike the corrupted tree and he will come.



Take this seed... and plant it in his remains when the deed is done. With care... something good can still grow from this sorrow.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92959;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92959,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92959; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92959,56,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92959; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92959,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92959;
DELETE FROM `quest_objectives` WHERE `QuestID`=92959;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (475157,92959,0,0,0,268220,1,0,0,0,0,1,'Seed planted in Sunderbark''s remains',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92959; DELETE FROM `gameobject_queststarter` WHERE `quest`=92959;
DELETE FROM `creature_questender` WHERE `quest`=92959; DELETE FROM `gameobject_questender` WHERE `quest`=92959;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (248366,92959,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (248366,92959,0);

-- 96435: A Fitting End
DELETE FROM `quest_template` WHERE `ID`=96435;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96435,2,616,0,96255,1,1.0,0,1,0,273296,34603008,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,273296,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Fitting End','Throw the warlock bones onto the bone pile near the slime pools.','<Felflick cackles gleefully as he regards the bloody bones of the Ashen Reign leaders.>



Oh this is just perfect!



<Felflick hops back and forth in his cage, snickering all the while.>



Now it is time to give those warlocks the fate they deserve. There is a massive bone pile to the west of here if you follow the road. Trust me, it''s impossible to miss. That''s where all their ''failed'' experiments go.



That is where I wish to dump these fools'' remains. Let the whole world know what failures they are!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96435;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96435,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96435; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96435,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96435; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96435,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96435;
DELETE FROM `quest_objectives` WHERE `QuestID`=96435;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474262,96435,0,0,0,266513,1,0,0,0,0,1,'Warlock Bones Thrown on Slime Altar',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96435; DELETE FROM `gameobject_queststarter` WHERE `quest`=96435;
DELETE FROM `creature_questender` WHERE `quest`=96435; DELETE FROM `gameobject_questender` WHERE `quest`=96435;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263757,96435,0);
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (652449,96435,0);

-- 93747: Violence Into Verdure
DELETE FROM `quest_template` WHERE `ID`=93747;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93747,2,616,0,0,2,1.0,0,1,0,269944,842006528,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,269944,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Violence Into Verdure','Plant the Enchanted Seeds near the Ruined Ballista, the Ruined Catapult, and the Ruined Flying Machine.','The old hulks of the war are decaying and rusting, but we can speed the process of reclamation.



Take this bag of the seeds that you collected before. I have given them a small helping of magic to speed their growth. Place them near the old war machinery and let them grow over and cover them. The memories of the war will fade into the past and nature will reclaim its space.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93747;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93747,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93747; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93747,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93747; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93747,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=93747;
DELETE FROM `quest_objectives` WHERE `QuestID`=93747;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474450,93747,0,0,1,262036,1,0,0,0,0,1,'Ruined Ballista reclaimed',71139),(474452,93747,0,1,4,266887,1,0,0,0,0,1,'Ruined Catapult reclaimed',71139),(474451,93747,0,2,3,266886,1,0,0,0,0,1,'Ruined Flying Machine reclaimed',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93747; DELETE FROM `gameobject_queststarter` WHERE `quest`=93747;
DELETE FROM `creature_questender` WHERE `quest`=93747; DELETE FROM `gameobject_questender` WHERE `quest`=93747;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93747,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,93747,0);

-- 95316: The Experimental Method
DELETE FROM `quest_template` WHERE `ID`=95316;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95316,2,616,0,0,5,1.0,0,1,0,273323,36700160,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,273323,1,0,0,0,0,0,0,275832,1,0,275833,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Experimental Method','Use the pinecones to destroy the Ashen Reign workstations.','Alright dirtwalker, you may have noticed the combination of pinecones and fel-infused slime is quite disgusting, if you ask me. It is, however, also very dangerous-- which is just what we need!



Take these pinecones and carefully--I repeat, carefully--make your way to the nearby warlock encampment. Once there, use these items to wreak havoc upon their precious workstations.



I am sure the results will be amusing for you to watch firsthand! This should certainly slow them down.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95316;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95316,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95316; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95316,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95316; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95316,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=95316;
DELETE FROM `quest_objectives` WHERE `QuestID`=95316;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472684,95316,0,0,1,263806,1,0,0,0,0,1,'Vessel Workstation disrupted',71139),(472685,95316,0,1,2,263808,1,0,0,0,0,1,'Disease Workstation disrupted',71139),(472686,95316,0,2,3,263807,1,0,0,0,0,1,'Alchemy Workstation disrupted',71139),(472687,95316,0,3,4,264352,1,0,0,0,0,1,'Slime Workstation disrupted',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95316; DELETE FROM `gameobject_queststarter` WHERE `quest`=95316;
DELETE FROM `creature_questender` WHERE `quest`=95316; DELETE FROM `gameobject_questender` WHERE `quest`=95316;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,95316,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,95316,0);

-- 93567: Ends Meet
DELETE FROM `quest_template` WHERE `ID`=93567;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93567,2,616,0,96558,3,1.0,0,1,0,274795,35782656,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,274795,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Ends Meet','Allow the Veteran of the Third War to tell his story at the broken cannon in Mourning''s Rest.','This mountain cliff to the southeast... the remains of the tower. Seared into my mind, their harrowing screams still echo forever in memories.



Allow me to unburden myself and tell you of my defeat.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93567;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93567,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93567; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93567,58,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93567; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93567,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=93567; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93567,4500,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=93567;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466751,93567,0,0,0,255777,1,0,0,0,0,1,'Veteran''s story told',71139),(477678,93567,1,1,1,274795,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93567; DELETE FROM `gameobject_queststarter` WHERE `quest`=93567;
DELETE FROM `creature_questender` WHERE `quest`=93567; DELETE FROM `gameobject_questender` WHERE `quest`=93567;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,93567,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265375,93567,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry`=93567;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES (19,0,93567,0,0,8,0,92102,0,0,'93567 - completed one previous quest');
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`Comment`) VALUES (19,0,93567,0,1,8,0,93551,0,0,'93567 - completed one previous quest');

-- 92592: Final Death
DELETE FROM `quest_template` WHERE `ID`=92592;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92592,2,616,0,0,5,1.0,0,1,0,274411,36700160,0,0,0,12261800583900083122,275347,1,0,0,0,0,0,0,274411,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Final Death','Use the Survivor''s Torch on the Bone Pile, then collect the Reanimator''s Amulet.','We''ve tried to get off da mountain, but da Scourge always stop us. A powerful lich reanimates da remains of da ones we destroy and sends dem against us again. Dat lich is da reason we can''t win!



Da lich has a pile of bones dat it uses to rebuild skeletons. Take dis torch, go to da ruins, and burn da bone pile. Da lich be sure to respond.



Bring me its amulet, and we destroy it and get rid of it for good!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92592;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92592,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92592; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92592,59,57,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92592; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92592,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=92592;
DELETE FROM `quest_objectives` WHERE `QuestID`=92592;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465180,92592,1,0,1,268573,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92592; DELETE FROM `gameobject_queststarter` WHERE `quest`=92592;
DELETE FROM `creature_questender` WHERE `quest`=92592; DELETE FROM `gameobject_questender` WHERE `quest`=92592;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92592,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92592,0);

-- 91698: Barkskin Breakout
DELETE FROM `quest_template` WHERE `ID`=91698;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91698,2,616,0,0,4,1.0,0,1,0,0,264,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Barkskin Breakout','Recover a Deadwood Key from a Deadwood Warden and return to the Barkskin Cage.','<A matriarchal furbolg speaks to you from within the cage>



"Deadwood trap me and my cub in tough cage. Key hang on Deadwood Warden belt. You hunt them, take key, lift latch, set us free. Do this, and Barkskin know your heart true."','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91698;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91698,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=91698; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91698,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91698; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91698,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=91698; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91698,12788,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=91698;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472498,91698,1,0,0,272936,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=91698; DELETE FROM `gameobject_queststarter` WHERE `quest`=91698;
DELETE FROM `creature_questender` WHERE `quest`=91698; DELETE FROM `gameobject_questender` WHERE `quest`=91698;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244425,91698,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244425,91698,0);

-- 92016: Rootwork
DELETE FROM `quest_template` WHERE `ID`=92016;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92016,2,616,0,0,3,1.0,0,1,0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Rootwork','Enter the Well of Eternity and examine the roots of Nordrassil.','The roots of Nordrassil stretch far and deep, thicker than riverbanks and older than memory. Such great size carries a great hunger. In healthy times, they drink of decay and renewal alike, drawing strength from the endless turning of the natural cycle.



But Hyjal has been wounded, its soil fouled by demonic venom.



Descend into the deepest depths of the Well of Eternity. Study the roots there closely. We must know whether they have drawn in too much corruption... or if the World Tree may yet endure.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92016;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92016,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92016; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92016,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92016; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92016,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=92016;
DELETE FROM `quest_objectives` WHERE `QuestID`=92016;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463944,92016,19,0,1,42746,0,0,0,0,0,1,'Nordrassil''s deep roots examined',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92016; DELETE FROM `gameobject_queststarter` WHERE `quest`=92016;
DELETE FROM `creature_questender` WHERE `quest`=92016; DELETE FROM `gameobject_questender` WHERE `quest`=92016;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,92016,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,92016,0);

-- 97009: Maerion's Misery
DELETE FROM `quest_template` WHERE `ID`=97009;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97009,2,616,0,97010,5,1.0,0,1,0,0,35651592,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Maerion''s Misery','Bring $1oa Felhound Spikes to Maerion Thaelemaches in Dae''gun.','Left bleeding and abandoned--thrown aside so an army could flee. I was meant to die buying them moments. 



Instead, I was cursed to endure, forced to watch ever-burning demons finish what steel could not. This is my fate.



But something is changing. Horde and Alliance return to this desecrated mountain, and war stirs again.



My fury answers it. 



If yours does as well, prove it. Bring me two handfuls of felhound spikes from these Defiling Hounds.



The pain will align our wills.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97009;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97009,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97009; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97009,59,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97009; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97009,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=97009; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (97009,18400,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=97009;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474726,97009,1,0,0,276100,12,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97009; DELETE FROM `gameobject_queststarter` WHERE `quest`=97009;
DELETE FROM `creature_questender` WHERE `quest`=97009; DELETE FROM `gameobject_questender` WHERE `quest`=97009;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97009,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267097,97009,0);

-- 96301: Power Wash
DELETE FROM `quest_template` WHERE `ID`=96301;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96301,2,616,0,0,2,1.0,0,1,0,274162,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Power Wash','Enter the Well of Eternity and observe its effects on the Venom-dripping Heart.','With the venomous, poisonous heart of the chimaera Ghansurok in hand, soak in the ancient waters of the Well of Eternity.



Watch closely how the waters react to the corruption, how nature remembers what systemic corruption has tried to unmake.



Bring the organ back to me, and together we will read the signs it bears, and learn whether balance can yet be restored... or if the wound runs too deep.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96301;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96301,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96301; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96301,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96301; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96301,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=96301;
DELETE FROM `quest_objectives` WHERE `QuestID`=96301;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473080,96301,19,0,0,42773,0,0,0,0,0,1,'Well of Eternity entered with the chimaera heart',71139),(473159,96301,1,1,1,274163,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96301; DELETE FROM `gameobject_queststarter` WHERE `quest`=96301;
DELETE FROM `creature_questender` WHERE `quest`=96301; DELETE FROM `gameobject_questender` WHERE `quest`=96301;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,96301,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264795,96301,0);

-- 96303: Memory Mist
DELETE FROM `quest_template` WHERE `ID`=96303;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96303,2,616,0,0,3,1.0,0,1,0,273857,0,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Memory Mist','Use the Enchanted Branch to release $1oa wisps around Nordrassil.','$n, the ancestral spirits called to Hyjal during the great battle weren''t all lost. Some linger still, drawn to Nordrassil after the great sacrifice. These wisps have stayed within the root canopy that hangs over the well, trapped in a state of purgatory between this world and the next.



Use this enchanted branch to bring peace to these wisps, joining their memories with eternity.



You need not release them all yourself. Recover the will of five and return the branch to us.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96303;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96303,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96303; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96303,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96303; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96303,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=96303;
DELETE FROM `quest_objectives` WHERE `QuestID`=96303;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472842,96303,0,0,0,264715,5,0,0,0,0,1,'Wisp released',71139),(472978,96303,1,1,1,273857,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96303; DELETE FROM `gameobject_queststarter` WHERE `quest`=96303;
DELETE FROM `creature_questender` WHERE `quest`=96303; DELETE FROM `gameobject_questender` WHERE `quest`=96303;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,96303,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,96303,0);

-- 96676: Unsealing Blackthorne Pact
DELETE FROM `quest_template` WHERE `ID`=96676;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96676,2,616,0,0,6,1.0,0,1,0,275646,35651584,0,0,0,6130900294268439629,275671,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275669,1,0,275685,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Unsealing Blackthorne Pact','Bring the Alliance Equipment to Johun "Punchy" Dillas in Hyjal.','Well, informant, you''re being promoted.



Take these updated orders to Johun at his base camp in Hyjal. There''s some additional equipment in here that he''ll be needing for our operations in the Summit.



Your assistance in these matters is pivotal to our overall strategy in Kalimdor, $n. Tarry not.



You are dismissed.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96676;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96676,96529,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96676; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96676,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96676; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96676,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=96676;
DELETE FROM `quest_objectives` WHERE `QuestID`=96676;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474271,96676,1,0,0,275646,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96676; DELETE FROM `gameobject_queststarter` WHERE `quest`=96676;
DELETE FROM `creature_questender` WHERE `quest`=96676; DELETE FROM `gameobject_questender` WHERE `quest`=96676;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,96676,0);

-- 90854: Leather for Inclement Weather
DELETE FROM `quest_template` WHERE `ID`=90854;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (90854,2,616,0,0,4,1.0,0,1,0,0,3145728,0,0,0,12261800583900083122,252877,1,252933,1,0,0,0,0,0,0,0,0,0,0,0,0,274719,1,0,274720,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Leather for Inclement Weather','Bring $1oa Rugged Armor Kits and $2oa Cured Rugged Hide to Zet''gan in Elderwild on Mount Hyjal.','Livin'' out in da wild for five years done take a toll on our supplies. We had to make dis place from scratch! We could use your skills as a leatherworker.



I need to repair some of da tents and buildings, and patch up some armor. You bring me a pair of Rugged Armor Kits and a Cured Rugged Hide, I help you turn it into something special.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=90854;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (90854,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=90854; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (90854,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=90854; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (90854,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=90854;
DELETE FROM `quest_objectives` WHERE `QuestID`=90854;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473433,90854,1,0,0,15564,2,0,0,0,0,1,NULL,71139),(473444,90854,1,1,2,15407,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=90854; DELETE FROM `gameobject_queststarter` WHERE `quest`=90854;
DELETE FROM `creature_questender` WHERE `quest`=90854; DELETE FROM `gameobject_questender` WHERE `quest`=90854;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,90854,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,90854,0);

-- 93584: Cult Closure
DELETE FROM `quest_template` WHERE `ID`=93584;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93584,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Cult Closure','Kill $1oa Blackthorne Adepts and $2oa Wild-branded Cultists.','The lands surrounding the Well of Eternity are overrun with followers of the Wild King. Many once stood beside us, bound by the same oaths, but their devotion has curdled into reckless zeal. They actively hinder our efforts to tend Nordrassil and protect the Well.



I will not pretend this is easy, nor that my hands will be clean. Still, we cannot allow them to harm our land or strike our flank when the greater incursion begins.



Thin their ranks swiftly, and may Elune forgive what necessity demands.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93584;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93584,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93584; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93584,60,56,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93584; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93584,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=93584; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (93584,24300,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=93584;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (470403,93584,0,0,0,249551,10,0,0,0,0,1,NULL,71139),(472977,93584,0,1,1,264570,10,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93584; DELETE FROM `gameobject_queststarter` WHERE `quest`=93584;
DELETE FROM `creature_questender` WHERE `quest`=93584; DELETE FROM `gameobject_questender` WHERE `quest`=93584;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,93584,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,93584,0);

-- 92609: Feathers in Flight
DELETE FROM `quest_template` WHERE `ID`=92609;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92609,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,12261800583900083122,275441,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Feathers in Flight','Gather $1oa Hyjal Owl Feathers for Zet''gan.','We been tryin'' ta leave many a time, but keep gettin'' pulled back ta defend our brothas an'' sistas. Wit our defenses dwindlin'', it''s time we get ta restockin''.



Today we be needin'' arrows. Lots an'' lots o'' dem.



Find dem big, beautiful birds and bring us back dem long feathers for da straight shootin'' arrows.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92609;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92609,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92609; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92609,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92609; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92609,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=92609;
DELETE FROM `quest_objectives` WHERE `QuestID`=92609;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465205,92609,1,0,0,253341,9,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92609; DELETE FROM `gameobject_queststarter` WHERE `quest`=92609;
DELETE FROM `creature_questender` WHERE `quest`=92609; DELETE FROM `gameobject_questender` WHERE `quest`=92609;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92609,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,92609,0);

-- 92094: Rocket Gnomes
DELETE FROM `quest_template` WHERE `ID`=92094;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92094,2,616,0,92702,1,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Rocket Gnomes','Wennzut Togglespring lost sight of his brother, Fenwick, floating in his parachute into Hyjal. Look for where he may have ended up.','My brother Fenwick and I recently finished a successful rocket test, the only problem is, he hasn''t come back yet! I lost sight of him floating off to the south after his parachute deployed.



It looks like he may have landed in Hyjal!



If you help him find his way out of where he landed, I''m sure he''d find a way to thank you. I''ll be grateful to have my brother back!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92094;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92094,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92094; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92094,57,52,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92094; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92094,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=92094;
DELETE FROM `quest_objectives` WHERE `QuestID`=92094;
DELETE FROM `creature_queststarter` WHERE `quest`=92094; DELETE FROM `gameobject_queststarter` WHERE `quest`=92094;
DELETE FROM `creature_questender` WHERE `quest`=92094; DELETE FROM `gameobject_questender` WHERE `quest`=92094;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249550,92094,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92094,0);

-- 96999: Wrap Return
DELETE FROM `quest_template` WHERE `ID`=96999;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96999,2,616,0,0,5,1.0,0,1,0,276064,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,277215,1,0,277222,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Wrap Return','Take the War Paint Wrap to someone in Sen''jin Village.','Whoever wore dis fought wit'' purpose. An'' Sen''jin be a small village... blood an'' kin run close dere.



Somebody back home be missin'' dis wrap--and da warrior who carried it.



When ya trek to Echo Isles, take dis wrap wit'' ya. Bring it home to Sen''jin. Dey''ll know who it belong to--and dey''ll honor ya for seein'' it returned.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96999;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96999,96998,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96999; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96999,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96999; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96999,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96999;
DELETE FROM `quest_objectives` WHERE `QuestID`=96999;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474693,96999,1,0,0,276064,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96999; DELETE FROM `gameobject_queststarter` WHERE `quest`=96999;
DELETE FROM `creature_questender` WHERE `quest`=96999; DELETE FROM `gameobject_questender` WHERE `quest`=96999;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,96999,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (3187,96999,0);

-- 96559: Supply Drop
DELETE FROM `quest_template` WHERE `ID`=96559;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96559,2,616,0,93383,3,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Supply Drop','Locate Fenwick Togglespring''s Pilot Survival Kit.','Every Gnomish test pilot knows that one must be prepared for the worst-case scenario when taking to our great skies!



That''s why we never leave the hangar without our pilot survival kits. They have a self-activating beacon attached that will radio our position home as soon as you open it. Not to mention being stuffed full of other useful supplies.



If you can find that pack wherever it fell, by all means open it immediately and help yourself to the contents. You''ll still be doing me a favor!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96559;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96559,92064,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96559; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96559,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96559; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96559,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=96559;
DELETE FROM `quest_objectives` WHERE `QuestID`=96559;
DELETE FROM `creature_queststarter` WHERE `quest`=96559; DELETE FROM `gameobject_queststarter` WHERE `quest`=96559;
DELETE FROM `creature_questender` WHERE `quest`=96559; DELETE FROM `gameobject_questender` WHERE `quest`=96559;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,96559,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,96559,0);

-- 96529: A Shaw Deal
DELETE FROM `quest_template` WHERE `ID`=96529;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96529,2,616,0,96676,5,1.0,0,1,0,274725,0,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'A Shaw Deal','Bring the Blackthorne Information to Master Mathias Shaw in Stormwind.','Your help has been key to our scouting efforts. Take this information to Master Mathias Shaw in Stormwind.



Remember, you''re not to speak of our activities here, my presence, or SI:7 involvement to anyone else. I have a lot to continue setting up here, and plans to keep on track. 



We''ll be in touch.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96529;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96529,96494,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96529; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96529,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96529; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96529,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=96529; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96529,18400,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=96529;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473493,96529,1,0,0,274725,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96529; DELETE FROM `gameobject_queststarter` WHERE `quest`=96529;
DELETE FROM `creature_questender` WHERE `quest`=96529; DELETE FROM `gameobject_questender` WHERE `quest`=96529;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (332,96529,0);

-- 96003: Drawing Down the Malevolent
DELETE FROM `quest_template` WHERE `ID`=96003;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96003,2,616,0,0,5,1.0,0,1,0,271879,36700160,0,0,0,18446744073709551615,275630,1,0,0,0,0,0,0,271879,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Drawing Down the Malevolent','Use the Eye of Endless Influence on Bethra''zel and Mazzogore to siphon their power, then deliver the killing blow.','As suspected, the vessels fused into something new--something powerful.



I suppose if the vessels capture stored energy, there must be a way to use that power to our advantage. Fel artifacts are rarely safe or easy to come by, but we might as well do something with it, hmm?



Time for a field test.



Take the crystal and use it against Bethra''zel and Mazzogore--two of their most powerful demons. Their presence alone has ensured the camp is well protected. Let''s see if we can change that.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96003;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96003,92960,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96003; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96003,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96003; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96003,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=96003;
DELETE FROM `quest_objectives` WHERE `QuestID`=96003;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (471800,96003,0,0,0,263427,1,0,0,0,0,1,'Bethra''zel slain',71139),(471805,96003,0,1,1,263426,1,0,0,0,0,1,'Mazzogore slain',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96003; DELETE FROM `gameobject_queststarter` WHERE `quest`=96003;
DELETE FROM `creature_questender` WHERE `quest`=96003; DELETE FROM `gameobject_questender` WHERE `quest`=96003;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96003,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96003,0);

-- 92702: Branch Out
DELETE FROM `quest_template` WHERE `ID`=92702;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92702,2,616,0,92064,1,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Branch Out','Locate a sturdy branch capable of reaching Fenwick Togglespring.','<Fenwick struggles to rock back and forth and gain some swaying motion.>



Hey! Hey you! Grab a stick and see if you can reach me, please? I''ve been stuck here so long my suspenders are chafing! I''ve got good things--GREAT things--to share with you! Fenwick Togglespring never gives false promises!



It''s my rusty brother back at the launch pad who clearly miscalculated a few things in our rocket launch capabilities! He''s mister false promises!



<Fenwick fails to grab an object out of reach.>','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92702;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92702,92094,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92702; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92702,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92702; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92702,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92702;
DELETE FROM `quest_objectives` WHERE `QuestID`=92702;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465428,92702,1,0,0,274617,1,0,0,0,0,1,'Grabbing branch retrieved',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92702; DELETE FROM `gameobject_queststarter` WHERE `quest`=92702;
DELETE FROM `creature_questender` WHERE `quest`=92702; DELETE FROM `gameobject_questender` WHERE `quest`=92702;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92702,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92702,0);

-- 97007: Wood Remains
DELETE FROM `quest_template` WHERE `ID`=97007;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97007,2,616,0,0,4,1.0,0,1,0,276099,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,276332,1,0,276333,1,0,276334,1,0,0,0,0,0,0,0,0,0,0,68,6,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Wood Remains','Return the notarized Sawyer Family Ledger to Abigail Sawyer in the War Quarter.','I''ve stamped the pertinent pages for Abigail''s records and updated our own documents.



Abigail will have to send a follow-up to the Royal Census when she intends to transport any of the property into Forsaken territories.



You may return her ledger and bring with it a reminder: Her contractual obligations to the War Quarter''s commissary are not yet fulfilled, so she would be prudent to wait before attempting to act on any of these pre-war ownership claims.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97007;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97007,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97007; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97007,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97007; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97007,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=97007;
DELETE FROM `quest_objectives` WHERE `QuestID`=97007;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474721,97007,1,0,0,276099,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97007; DELETE FROM `gameobject_queststarter` WHERE `quest`=97007;
DELETE FROM `creature_questender` WHERE `quest`=97007; DELETE FROM `gameobject_questender` WHERE `quest`=97007;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (4604,97007,0);

-- 92189: Back to the Grind
DELETE FROM `quest_template` WHERE `ID`=92189;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92189,2,616,0,0,4,1.0,0,1,0,0,3145736,0,0,0,6130900294268439629,274718,1,251468,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Back to the Grind','Bring $1oa Dense Sharpening Stones and $2oa Dense Grinding Stones to Trigg Ironhand in Elderwild on Mount Hyjal.','Och, we had to make this village from scratch with what we could scrounge up after the war. All of the fighting has taken a toll on our weapons, not to mention the need for tools!



I can always tell another blacksmith. Think you could spare the time and materials to make me some Dense Sharpening and Dense Grinding Stones? We could really use ''em!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92189;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92189,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92189; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92189,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92189; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92189,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=92189;
DELETE FROM `quest_objectives` WHERE `QuestID`=92189;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473440,92189,1,0,0,12404,2,0,0,0,0,1,NULL,71139),(473441,92189,1,1,1,12644,2,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92189; DELETE FROM `gameobject_queststarter` WHERE `quest`=92189;
DELETE FROM `creature_questender` WHERE `quest`=92189; DELETE FROM `gameobject_questender` WHERE `quest`=92189;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (265866,92189,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (265866,92189,0);

-- 93617: Prey and Predator
DELETE FROM `quest_template` WHERE `ID`=93617;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93617,2,616,0,0,3,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,276339,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Prey and Predator','Dissuade stags from acting as predators.','The hierarchy of the Wild Gods is bent. Now, all is in motion, and the nature of the world is as malleable as clay!



No more will my kin suffer the fangs of predators, for now, we shall prey upon all who have devoured us!



Tremble, fragile creature, for you have neither the strength nor the speed to dissuade us!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93617;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93617,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93617; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93617,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93617; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93617,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=93617;
DELETE FROM `quest_objectives` WHERE `QuestID`=93617;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467752,93617,0,0,0,256809,6,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93617; DELETE FROM `gameobject_queststarter` WHERE `quest`=93617;
DELETE FROM `creature_questender` WHERE `quest`=93617; DELETE FROM `gameobject_questender` WHERE `quest`=93617;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,93617,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,93617,0);

-- 94504: Barkskin Beginnings
DELETE FROM `quest_template` WHERE `ID`=94504;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94504,2,616,0,0,3,1.0,0,1,0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2747,7,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Barkskin Beginnings','Raise your reputation with the Barkskin Burrow to Neutral.','Some may speak with you now, but not all. For more of our tribe to be what you know as friend, you must not rush.



Stay by our side, work with our young and old, and guard us from those who wish us harm.



When you have more to bring to us, we will have more to share.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=94504;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (94504,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=94504; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94504,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94504; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94504,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=94504;
DELETE FROM `quest_objectives` WHERE `QuestID`=94504;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (468839,94504,6,0,-1,2747,0,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=94504; DELETE FROM `gameobject_queststarter` WHERE `quest`=94504;
DELETE FROM `creature_questender` WHERE `quest`=94504; DELETE FROM `gameobject_questender` WHERE `quest`=94504;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256627,94504,0);
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256627,94504,0);

-- 93383: Contents Under Pressure
DELETE FROM `quest_template` WHERE `ID`=93383;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93383,2,616,0,0,2,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,275715,1,0,275721,1,0,275729,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Contents Under Pressure','Wait until you can safely open the Personal Survival Pack.','A sturdy backpack stuffed with survival equipment and radio receivers lies between prickly bushes. There''s a flashing indicator light on one of the radios.



You reach for the bag and the radio strapped to the backpack buzzes to life.



"Pilot present! Gnomal Positioning System establishing uplink!



Confirming contents to dispense: Aviator''s Survival Kit, Three Day, One Size, Quantity One



Please stand by while security mechanism discharges safely before opening."','Security Countdown Elapsed','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93383;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93383,96559,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93383; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93383,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93383; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93383,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=93383;
DELETE FROM `quest_objectives` WHERE `QuestID`=93383;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (466461,93383,0,0,0,254777,1,0,0,0,0,1,'Personal Survival Pack safely discharged',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93383; DELETE FROM `gameobject_queststarter` WHERE `quest`=93383;
DELETE FROM `creature_questender` WHERE `quest`=93383; DELETE FROM `gameobject_questender` WHERE `quest`=93383;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (254644,93383,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254644,93383,0);

-- 95027: Feathers in Flight
DELETE FROM `quest_template` WHERE `ID`=95027;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95027,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,6130900294268439629,275439,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Feathers in Flight','Head south into the valley and collect owl feathers from their nests.','We always need more arrows for hunting and fighting, and for feathers, we use the white feathers of the Hyjal owl. They''re naturally fluffy and soft, but I stiffen them up with a mixture designed to make them perfect for fletching.



You can get feathers from the owls, of course, but they also leave behind feathers in their nests, which you can find all over to the south of here.



Bring back a bundle of feathers, all right?','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95027;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95027,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95027; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95027,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95027; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95027,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=95027;
DELETE FROM `quest_objectives` WHERE `QuestID`=95027;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (469624,95027,1,0,0,253341,9,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95027; DELETE FROM `gameobject_queststarter` WHERE `quest`=95027;
DELETE FROM `creature_questender` WHERE `quest`=95027; DELETE FROM `gameobject_questender` WHERE `quest`=95027;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,95027,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,95027,0);

-- 96252: Tarnished Treasures
DELETE FROM `quest_template` WHERE `ID`=96252;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96252,2,616,0,0,3,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,275831,1,0,0,0,0,0,0,273164,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Tarnished Treasures','Collect $1oa Tarnished Highfeather Bangles from Wormwing Harpy nests.','$C, I would ask a favor of you. One that is deeply personal.



When they ambushed and killed my sisters, the Wormwings took their jewelry claiming these treasures as trophies of battle. What''s worse, they''ve stashed our treasures in their nests with their unborn young; further proof of their depravity.



Please collect my fallen sisters'' treasures. Avoid harming the unhatched eggs if you can, but I''ll lose no sleep over the broken eggs of our enemies.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96252;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96252,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96252; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96252,58,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96252; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96252,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96252;
DELETE FROM `quest_objectives` WHERE `QuestID`=96252;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472623,96252,1,0,1,273164,8,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96252; DELETE FROM `gameobject_queststarter` WHERE `quest`=96252;
DELETE FROM `creature_questender` WHERE `quest`=96252; DELETE FROM `gameobject_questender` WHERE `quest`=96252;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,96252,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,96252,0);

-- 96077: Belle's Ring
DELETE FROM `quest_template` WHERE `ID`=96077;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96077,2,616,0,0,5,1.0,0,1,0,273799,36700160,0,0,0,6130900294268439629,273800,1,0,0,0,0,0,0,273799,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Belle''s Ring','Deliver the ring to Michelle Belle at the Lion''s Pride Inn in Elwynn Forest.','Yes, Thomas Belle.



<Daythor''s demeanor changes suddenly, appearing as though to recall a fond memory of this individual.>



Thomas was one of the first to fall as the scourge laid siege to our outpost. I hadn''t heard of his passing until the battle was over. Tragic... He was such a promising young man.



I suppose it would be right for us to deliver this to his beloved Michelle. If memory serves me right, he spoke often of Goldshire.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96077;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96077,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96077; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96077,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96077; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96077,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96077;
DELETE FROM `quest_objectives` WHERE `QuestID`=96077;
DELETE FROM `creature_queststarter` WHERE `quest`=96077; DELETE FROM `gameobject_queststarter` WHERE `quest`=96077;
DELETE FROM `creature_questender` WHERE `quest`=96077; DELETE FROM `gameobject_questender` WHERE `quest`=96077;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (2329,96077,0);

-- 90750: More Work?
DELETE FROM `quest_template` WHERE `ID`=90750;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (90750,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'More Work?','Speak with the peasant to let him know the job''s done.','Battles are often long and hard fought, led by those willing to stand against an imminent threat and look death in the face.



The truth is, many sacrifices were made, not just on the battlefield. We often overlook those who do their part to contribute.



Just yonder is a peasant by the name of... well come to think of it, I don''t even know his name. What kind of person am I? He''s kept us well-tended and nourished throughout our stay.



Could you speak with him? Let him know the job''s done.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=90750;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (90750,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=90750; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (90750,55,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=90750; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (90750,2,55);
DELETE FROM `quest_classic_money` WHERE `ID`=90750;
DELETE FROM `quest_objectives` WHERE `QuestID`=90750;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472779,90750,3,0,0,251320,1,0,0,0,0,1,'Speak with the worker',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=90750; DELETE FROM `gameobject_queststarter` WHERE `quest`=90750;
DELETE FROM `creature_questender` WHERE `quest`=90750; DELETE FROM `gameobject_questender` WHERE `quest`=90750;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,90750,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (264521,90750,0);

-- 92014: Fox Hole
DELETE FROM `quest_template` WHERE `ID`=92014;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92014,2,616,0,96992,5,1.0,0,1,0,0,8,0,0,0,6130900294268439629,275633,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Fox Hole','Return $1oa Rustleaf Fox Tails to Johun "Punchy" Dillas in Hyjal.','Every time I take my attention off the supplies I''ve lugged up here for more than a few minutes, one of nature''s finest thieves is pilfering and rummaging through it.



The damned foxes seem to have made a burrow beneath the boulders nearby. Apparently, me digging out this hole gave them an idea of their own.



I''m working on a solution. Tell you what, bring back some of their fox tails. That''ll teach them a lesson, and I''ll hang the tails around the perimeter to scare the others off!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92014;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92014,92015,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92014; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92014,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92014; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92014,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=92014;
DELETE FROM `quest_objectives` WHERE `QuestID`=92014;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (473383,92014,1,0,0,274586,9,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92014; DELETE FROM `gameobject_queststarter` WHERE `quest`=92014;
DELETE FROM `creature_questender` WHERE `quest`=92014; DELETE FROM `gameobject_questender` WHERE `quest`=92014;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92014,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92014,0);

-- 96957: Bone Sweet Bone
DELETE FROM `quest_template` WHERE `ID`=96957;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96957,2,616,0,0,4,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Bone Sweet Bone','Collect $1oa Sun-Bleached Bones.','Listen, mortal. Though it may not appear a glorious job, those that are under my wing help keep the natural balance. We return many essential nutrients to the soil, allowing for new life.



These undead have disrupted the cycle here and have driven off those that seek shelter under my wings. While you are out there being the little murderous creature you are, would you collect some bones for me?



I would like to rebuild the nests of my children and followers so we may feast when this blight has ended.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96957;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96957,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96957; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96957,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96957; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96957,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=96957; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (96957,12788,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=96957;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474606,96957,1,0,0,275927,20,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96957; DELETE FROM `gameobject_queststarter` WHERE `quest`=96957;
DELETE FROM `creature_questender` WHERE `quest`=96957; DELETE FROM `gameobject_questender` WHERE `quest`=96957;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96957,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (267113,96957,0);

-- 96992: Resupply
DELETE FROM `quest_template` WHERE `ID`=96992;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96992,2,616,0,92593,3,1.0,0,1,0,0,33554440,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Resupply','Look through the burned buildings in the Cradle of Tranquility for $2oa Metal Brackets and $1oa Nails and return to Johun "Punchy" Dillas in Hyjal.','You know, they packed enough tools to get the essentials started, but there''s never enough fastening material. Only so much cordage-winding my hands can take.



Resourcefulness is even better than being prepared.



Take an empty bag to the burned-down remains of the alliance buildings around the Cradle of Tranquility southwest of here, and fill it with as many nails and brackets as you can find in the ashes.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96992;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96992,92014,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96992; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96992,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96992; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96992,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=96992;
DELETE FROM `quest_objectives` WHERE `QuestID`=96992;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474668,96992,1,0,0,276087,30,0,0,0,0,1,NULL,71139),(474707,96992,1,1,1,276088,6,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=96992; DELETE FROM `gameobject_queststarter` WHERE `quest`=96992;
DELETE FROM `creature_questender` WHERE `quest`=96992; DELETE FROM `gameobject_questender` WHERE `quest`=96992;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,96992,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,96992,0);

-- 92449: Blight No More
DELETE FROM `quest_template` WHERE `ID`=92449;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92449,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,6130900294268439629,275438,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Blight No More','Eliminate $1oa Forgotten Soldiers and $2oa Fleshflay Raveners.','Ever since we escaped the war we have struggled to secure our safety, surrounded by foes on all sides, beset by constant danger.



Our old holdout to the east is overrun with undead. These scourge meander mindlessly--a sad but dangerous remnant. Without the guidance of their commanders, they are lost... but still deadly.



Though we''ve tried, we have yet to succeed in eliminating their presence. At the very least, with your help, we can push them back to secure our safety... for now.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92449;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92449,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92449; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92449,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92449; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92449,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=92449;
DELETE FROM `quest_objectives` WHERE `QuestID`=92449;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (472778,92449,0,0,0,249247,3,0,0,0,0,1,NULL,71139),(472459,92449,0,1,4,249228,12,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92449; DELETE FROM `gameobject_queststarter` WHERE `quest`=92449;
DELETE FROM `creature_questender` WHERE `quest`=92449; DELETE FROM `gameobject_questender` WHERE `quest`=92449;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92449,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,92449,0);

-- 92015: Area Denial Skunks
DELETE FROM `quest_template` WHERE `ID`=92015;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92015,2,616,0,92014,2,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Area Denial Skunks','Make skunks leave the area around Johun''s equipment without killing them.','You say you want to help? Alright, I''ve got a task for ya.



Ever been skunked on a hot day? Nothing worse, I tell you. Bloody things cover everything within spittin'' distance in the most vile lingering stench!



A family of skunks have started making their home behind my equipment crates. Help me gently expel them from our perimeter and I''ll think about sharing some of this gear, once we can get to it...



I can''t stress this enough: don''t attack them - they WILL spray you!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92015;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92015,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92015; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92015,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92015; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92015,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92015;
DELETE FROM `quest_objectives` WHERE `QuestID`=92015;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (463938,92015,0,0,0,249845,6,0,0,0,0,1,'Skunks repelled',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92015; DELETE FROM `gameobject_queststarter` WHERE `quest`=92015;
DELETE FROM `creature_questender` WHERE `quest`=92015; DELETE FROM `gameobject_questender` WHERE `quest`=92015;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92015,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92015,0);

-- 92064: Tree Free
DELETE FROM `quest_template` WHERE `ID`=92064;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92064,2,616,0,96559,1,1.0,0,1,1253369,0,1048584,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Tree Free','Break the tree branch to free Fenwick Togglespring.','Let''s try something else. You see that branch up there? Yep! That one. I need you to break it for me. I''ve got plenty of ropes tangled elsewhere, so there''s no chance for catastrophic failure... I hope.



Take a safe step back and take a few swings at this branch, would you?



<Fenwick gestures at something above his head.>



Please be careful!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92064;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92064,92702,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92064; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92064,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92064; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92064,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=92064;
DELETE FROM `quest_objectives` WHERE `QuestID`=92064;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (464114,92064,0,0,1,254501,1,0,0,0,0,1,'Tree Branch destroyed',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92064; DELETE FROM `gameobject_queststarter` WHERE `quest`=92064;
DELETE FROM `creature_questender` WHERE `quest`=92064; DELETE FROM `gameobject_questender` WHERE `quest`=92064;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92064,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249549,92064,0);

-- 92593: Avalanche of Corruption
DELETE FROM `quest_template` WHERE `ID`=92593;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92593,2,616,0,96494,3,1.0,0,1,0,0,264,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Avalanche of Corruption','Enter Dae''gun and locate a high vantage point, then report details to Johun.','Well, you''ve shown you''re capable enough to handle the busy work. Now we can see if you can be trusted to handle greater threats.



Setting up an intelligence station here is only step one of the job. If you want to help lay the foundations for what''s to come, carefully enter Dae''gun, the remains of the Horde base.



Find a high point suitable for an outlook''s post. Report back with details about the area, and we''ll see about getting you properly briefed.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92593;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92593,96992,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92593; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92593,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92593; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92593,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=92593;
DELETE FROM `quest_objectives` WHERE `QuestID`=92593;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (465181,92593,19,0,2,43106,0,0,0,0,0,1,'Dae''gun Horde Tower scouted',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92593; DELETE FROM `gameobject_queststarter` WHERE `quest`=92593;
DELETE FROM `creature_questender` WHERE `quest`=92593; DELETE FROM `gameobject_questender` WHERE `quest`=92593;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92593,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249234,92593,0);

-- 97006: Notarized Claim
DELETE FROM `quest_template` WHERE `ID`=97006;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (97006,2,616,0,0,1,1.0,0,1,0,276099,0,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Notarized Claim','Take the Sawyer Family Ledger to Royal Overseer Bauhaus in Undercity''s Trade Quarter.','I''ve added a note and my signature beside my name on the original page.



Take it to Royal Overseer Bauhaus at the Undercity Census and explain where it was found. He must know how it came to me while I remained at my shop.



You can be honest and say to him that Abigail Sawyer told another stranger her sob story and you happened to actually have the means to follow up on it.



Again, thank you for doing this for my family.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=97006;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (97006,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=97006; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (97006,60,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=97006; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (97006,2,60);
DELETE FROM `quest_classic_money` WHERE `ID`=97006;
DELETE FROM `quest_objectives` WHERE `QuestID`=97006;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (474719,97006,1,0,0,276099,1,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=97006; DELETE FROM `gameobject_queststarter` WHERE `quest`=97006;
DELETE FROM `creature_questender` WHERE `quest`=97006; DELETE FROM `gameobject_questender` WHERE `quest`=97006;
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (10781,97006,0);

-- 93828: Herbs of the Hollow
DELETE FROM `quest_template` WHERE `ID`=93828;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (93828,2,616,0,0,3,1.0,0,1,0,0,4194568,8192,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2747,5,32500,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Herbs of the Hollow','Collect $1oa Dried Hanging Herbs from around Barkskin Burrow and return them to Fennar Mossmane.','The mountain''s breath is damp here by the spring, and my herbs will not dry in this thick air. When our kin return from the wild, they hang their packs wherever the roots allow good air, spread through the den.



Go now. Find the strands of dried herbs hung round our home and bring them to me. With them, I will weave wraps and wards to keep our spirits strong.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=93828;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (93828,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=93828; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (93828,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=93828; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (93828,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=93828;
DELETE FROM `quest_objectives` WHERE `QuestID`=93828;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (467540,93828,2,0,2,617129,10,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=93828; DELETE FROM `gameobject_queststarter` WHERE `quest`=93828;
DELETE FROM `creature_questender` WHERE `quest`=93828; DELETE FROM `gameobject_questender` WHERE `quest`=93828;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256626,93828,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256626,93828,0);

-- 96978: Violent Venison
DELETE FROM `quest_template` WHERE `ID`=96978;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96978,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Violent Venison','Speak to the Wild God, Kala''th.','Ever since those nasty Blackthorne druids came to power many of the less powerful gods here on Hyjal have... well to be blunt they''ve attempted to upend the natural order of things.



The very worst offender of this is Kala''th.



<Jereman rolls her eyes.>



That silly deer seems to fashion herself and her herd as predators. Again.



Don''t get me wrong, it was quite amusing at first, but now it is time we get things back in wing.



Go speak to her to see if you can bring her back to reason, please.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96978;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96978,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96978; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96978,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96978; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96978,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=96978;
DELETE FROM `quest_objectives` WHERE `QuestID`=96978;
DELETE FROM `creature_queststarter` WHERE `quest`=96978; DELETE FROM `gameobject_queststarter` WHERE `quest`=96978;
DELETE FROM `creature_questender` WHERE `quest`=96978; DELETE FROM `gameobject_questender` WHERE `quest`=96978;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (267158,96978,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (255693,96978,0);

-- 91688: To the Summit of Eternity
DELETE FROM `quest_template` WHERE `ID`=91688;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91688,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'To the Summit of Eternity','Travel to the Summit of Eternity and speak with the druids about the survivor village.','You''ve managed to cut a swath through the undead that have kept us trapped here for so many years, and for that we can never repay you.



I have one more favor to ask, on behalf of us all. We know that there are druids at the summit. They protect Nordrassil and the Well of Eternity.



Why did they never come help us to escape?



For five years we have been trapped here. At last we have a glimmer of hope... but why didn''t the druids come for us?



Let someone know that we''re still alive!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91688;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91688,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=91688; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91688,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91688; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91688,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=91688; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (91688,900,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=91688;
DELETE FROM `creature_queststarter` WHERE `quest`=91688; DELETE FROM `gameobject_queststarter` WHERE `quest`=91688;
DELETE FROM `creature_questender` WHERE `quest`=91688; DELETE FROM `gameobject_questender` WHERE `quest`=91688;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,91688,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,91688,0);

-- 95248: To the Summit of Eternity
DELETE FROM `quest_template` WHERE `ID`=95248;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95248,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'To the Summit of Eternity','Travel to the Summit of Eternity and speak with the druids about the survivor village.','You cut down so many of da Scourge dat we finally have a little safety. For dat, we be thankful.



One more thing. We know dat there are druids at da summit. Dey protect da great tree and da well.



How come dey never helped us?



We been here five years! Why did dey never even send a message to anyone about us? Let someone know dat we still here, we still alive!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95248;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95248,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95248; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95248,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95248; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95248,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=95248; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95248,900,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=95248;
DELETE FROM `creature_queststarter` WHERE `quest`=95248; DELETE FROM `gameobject_queststarter` WHERE `quest`=95248;
DELETE FROM `creature_questender` WHERE `quest`=95248; DELETE FROM `gameobject_questender` WHERE `quest`=95248;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,95248,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,95248,0);

-- 96833: Venom Maws
DELETE FROM `quest_template` WHERE `ID`=96833;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96833,2,616,0,0,1,1.0,0,1,0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Venom Maws','Pass on the warning of the aggressive chimaera known as Ghansurok to others on the mountain.','Gh... Ghan. Sur... Okk... Ghansurok. That''s the fel chimaera''s name. I thought I could manage out here... ugh... alone. No chance. Picked me clean into the air.



Stuck my dagger through its closest eye I could find, and I fell farther than the tree tops.



I wasn''t the only one who bit off more than I could chew this time. Haha--agh... I shouldn''t make myself laugh, this hurts bad enough.



Broken bones we could mend, but... the venom... is too vile.



Pass on a warning. I beg you!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96833;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96833,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96833; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96833,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96833; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96833,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=96833;
DELETE FROM `quest_objectives` WHERE `QuestID`=96833;
DELETE FROM `creature_queststarter` WHERE `quest`=96833; DELETE FROM `gameobject_queststarter` WHERE `quest`=96833;
DELETE FROM `creature_questender` WHERE `quest`=96833; DELETE FROM `gameobject_questender` WHERE `quest`=96833;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (266803,96833,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256222,96833,0);

-- 95108: Mystic Mix
DELETE FROM `quest_template` WHERE `ID`=95108;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95108,2,616,0,0,4,1.0,0,1,0,0,8,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2747,5,32500,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Mystic Mix','Kill two Deadwood Death Mystics and destroy two Deadwood Cauldrons within Deadwood Den.','With far sight, we have seen their den. Deadwood brew dark rites in their pots. They feed this foul mix to their young, so bad roots take. Then they learn to fight with vile ways.



Go, stop this spread. Slay the dark ones and smash their stew.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95108;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95108,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95108; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95108,58,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95108; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95108,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=95108; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (95108,12788,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=95108;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (469831,95108,0,0,1,259876,2,0,0,0,0,1,NULL,71139),(470230,95108,0,1,2,260373,1,0,0,0,0,1,'First Cauldron Destroyed',71139),(470229,95108,0,2,0,260374,1,0,0,0,0,1,'Second Cauldron Destroyed',71139);
DELETE FROM `creature_queststarter` WHERE `quest`=95108; DELETE FROM `gameobject_queststarter` WHERE `quest`=95108;
DELETE FROM `creature_questender` WHERE `quest`=95108; DELETE FROM `gameobject_questender` WHERE `quest`=95108;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (256650,95108,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (256627,95108,0);


-- 94782: The Western Post
DELETE FROM `quest_template` WHERE `ID`=94782;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (94782,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,12261800583900083122,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Western Post','Meet Zet''gan at the outpost.','With the warlocks under control, I''d say this area''s well in wing.



<The crow nods sagely, looking pleased.>



Though our work here is done, there are other areas that could use your help and as an underwing of mine I would like you to go see what all the fuss is about.



Follow the path northwest up the road to the old outpost. An old friend awaits!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=94782;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (94782,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=94782; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (94782,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=94782; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (94782,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=94782;
DELETE FROM `quest_objectives` WHERE `QuestID`=94782;
DELETE FROM `creature_queststarter` WHERE `quest`=94782; DELETE FROM `gameobject_queststarter` WHERE `quest`=94782;
DELETE FROM `creature_questender` WHERE `quest`=94782; DELETE FROM `gameobject_questender` WHERE `quest`=94782;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,94782,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244511,94782,0);

-- 91881: The Western Post
DELETE FROM `quest_template` WHERE `ID`=91881;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (91881,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Western Post','Meet Sefira Everbright at the outpost.','With the warlocks under control, I''d say this area''s well in wing.



<The crow nods sagely, looking pleased.>



Though our work here is done, there are other areas that could use your help and as an underwing of mine I would like you to go see what all the fuss is about.



Follow the path northwest up the road to the old tern outpost. An old friend awaits!','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=91881;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (91881,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=91881; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (91881,57,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=91881; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (91881,2,57);
DELETE FROM `quest_classic_money` WHERE `ID`=91881;
DELETE FROM `quest_objectives` WHERE `QuestID`=91881;
DELETE FROM `creature_queststarter` WHERE `quest`=91881; DELETE FROM `gameobject_queststarter` WHERE `quest`=91881;
DELETE FROM `creature_questender` WHERE `quest`=91881; DELETE FROM `gameobject_questender` WHERE `quest`=91881;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (257753,91881,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,91881,0);

-- 92147: Highfeather Helper
DELETE FROM `quest_template` WHERE `ID`=92147;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92147,2,616,0,0,5,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'Highfeather Helper','Slay $1oa Wormwing harpies on Mount Hyjal and bring their feathers to Phoebe Highfeather.','I am one of the last of the Highfeathers, the true followers of Aviana. We respect and revere the Matron of the Skies, and we call the Druids of the Talon our allies.



The Wormwing harpies have overrun much of this plateau. They reject our protector Aviana, and seek only to despoil the lands around us.



Blood has been spilled and must be repaid. Scatter their feathers to the wind.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92147;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92147,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92147; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92147,58,55,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92147; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92147,2,58);
DELETE FROM `quest_classic_money` WHERE `ID`=92147; INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES (92147,20029,0);
DELETE FROM `quest_objectives` WHERE `QuestID`=92147;
INSERT INTO `quest_objectives` (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,`ProgressBarWeight`,`Visible`,`Description`,`VerifiedBuild`) VALUES (470470,92147,1,0,3,268997,18,0,0,0,0,1,NULL,71139);
DELETE FROM `creature_queststarter` WHERE `quest`=92147; DELETE FROM `gameobject_queststarter` WHERE `quest`=92147;
DELETE FROM `creature_questender` WHERE `quest`=92147; DELETE FROM `gameobject_questender` WHERE `quest`=92147;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,92147,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (260825,92147,0);

-- 96025: As the Crow Flies
DELETE FROM `quest_template` WHERE `ID`=96025;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (96025,2,616,0,0,1,1.0,0,1,0,0,36700168,0,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'As the Crow Flies','Meet Elaena''s friend at the summit in Hyjal.','Thank you for your help, $n. A dear friend of mine awaits your arrival at the summit.



You can find her up the road to the east.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=96025;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (96025,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=96025; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (96025,59,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=96025; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (96025,2,59);
DELETE FROM `quest_classic_money` WHERE `ID`=96025;
DELETE FROM `quest_objectives` WHERE `QuestID`=96025;
DELETE FROM `creature_queststarter` WHERE `quest`=96025; DELETE FROM `gameobject_queststarter` WHERE `quest`=96025;
DELETE FROM `creature_questender` WHERE `quest`=96025; DELETE FROM `gameobject_questender` WHERE `quest`=96025;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (263406,96025,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (254915,96025,0);

-- 95218: More of the Same
DELETE FROM `quest_template` WHERE `ID`=95218;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (95218,2,616,0,0,1,1.0,0,1,0,0,8,0,0,0,6130900294268439629,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,72,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'More of the Same','Speak with Sefira Everbright.','The Light has forsaken me. A purpose served, and now everything... gone...



It''s just a matter of time until the light turns to darkness.



I fought against the demons and scourge forces with a ferocity I did not know the Light could produce... and yet, I sit here, talking to you, feeling... well, I can''t quite put it into words. Some reclaim their purpose after loss, yet I struggle... After all, I am only who I am.



Now, unless the commander has one last call to action, I await what comes next.','','',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=95218;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (95218,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=95218; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (95218,56,54,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=95218; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (95218,2,56);
DELETE FROM `quest_classic_money` WHERE `ID`=95218;
DELETE FROM `quest_objectives` WHERE `QuestID`=95218;
DELETE FROM `creature_queststarter` WHERE `quest`=95218; DELETE FROM `gameobject_queststarter` WHERE `quest`=95218;
DELETE FROM `creature_questender` WHERE `quest`=95218; DELETE FROM `gameobject_questender` WHERE `quest`=95218;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,95218,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (244517,95218,0);

-- 92521: The Demon Tower
DELETE FROM `quest_template` WHERE `ID`=92521;
INSERT INTO `quest_template` (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,`RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`RewardSpell`,`StartItem`,`Flags`,`FlagsEx`,`FlagsEx2`,`TimeAllowed`,`AllowableRaces`,`RewardItem1`,`RewardAmount1`,`RewardItem2`,`RewardAmount2`,`RewardItem3`,`RewardAmount3`,`RewardItem4`,`RewardAmount4`,`ItemDrop1`,`ItemDropQuantity1`,`ItemDrop2`,`ItemDropQuantity2`,`ItemDrop3`,`ItemDropQuantity3`,`ItemDrop4`,`ItemDropQuantity4`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,`RewardChoiceItemDisplayID1`,`RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemDisplayID2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,`RewardChoiceItemDisplayID3`,`RewardChoiceItemID4`,`RewardChoiceItemQuantity4`,`RewardChoiceItemDisplayID4`,`RewardChoiceItemID5`,`RewardChoiceItemQuantity5`,`RewardChoiceItemDisplayID5`,`RewardChoiceItemID6`,`RewardChoiceItemQuantity6`,`RewardChoiceItemDisplayID6`,`RewardFactionID1`,`RewardFactionValue1`,`RewardFactionOverride1`,`RewardFactionCapIn1`,`RewardFactionID2`,`RewardFactionValue2`,`RewardFactionOverride2`,`RewardFactionCapIn2`,`RewardFactionID3`,`RewardFactionValue3`,`RewardFactionOverride3`,`RewardFactionCapIn3`,`RewardFactionID4`,`RewardFactionValue4`,`RewardFactionOverride4`,`RewardFactionCapIn4`,`RewardFactionID5`,`RewardFactionValue5`,`RewardFactionOverride5`,`RewardFactionCapIn5`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`) VALUES (92521,2,616,0,0,0,1.0,0,1,0,0,36700168,64,0,0,18446744073709551615,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,'The Demon Tower','Spy on Hnaz''s imp at the tower with the captive satyr.','You know I''m a warlock, right? Now reduced to squalor and meat-cutting, but once a mighty magician!



My imp keeps wandering off and while I could just call him back, I''m kinda curious about what he''s doing. He''s been sneaking off to talk to a bound satyr at a tower to the southeast of here. If you wouldn''t mind, I''d like to know what they''re talking about.



I''m sure it''s nothing to worry about, but you can never tell with demons, right?','','Speak with the captive satyr',71139);
DELETE FROM `quest_template_addon` WHERE `ID`=92521;
INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`ProvidedItemCount`) VALUES (92521,0,0);
DELETE FROM `quest_classic_level` WHERE `ID`=92521; INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES (92521,0,0,0);
DELETE FROM `quest_template_classic_level` WHERE `ID`=92521; INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`) VALUES (92521,2,0);
DELETE FROM `quest_classic_money` WHERE `ID`=92521;
DELETE FROM `quest_objectives` WHERE `QuestID`=92521;
DELETE FROM `creature_queststarter` WHERE `quest`=92521; DELETE FROM `gameobject_queststarter` WHERE `quest`=92521;
DELETE FROM `creature_questender` WHERE `quest`=92521; DELETE FROM `gameobject_questender` WHERE `quest`=92521;
INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES (249968,92521,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (249968,92521,0);

COMMIT;
