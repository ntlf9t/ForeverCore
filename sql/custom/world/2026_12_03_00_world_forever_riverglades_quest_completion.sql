-- WoW Forever: finish the Riverglades quest set.
-- Public live quest data: Efficient Games (https://efficient.games), CC BY 4.0.
-- Quest 96084 additionally needs its client spell-focus object in the world.
-- [REUSE ME] quests 95331 and 98426 are deliberately not imported.
-- 95181 keeps its complete quest/item record but remains without a starter: no live source identifies Azka's NPC entry or spot.

SET @RIVERGLADES_VERIFIED_BUILD = 71139;

DELETE FROM `quest_objectives` WHERE `QuestID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_objectives` WHERE `ID` BETWEEN 990000001 AND 990000017;
DELETE FROM `quest_offer_reward` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_request_items` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_classic_money` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_classic_level` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_template_classic_level` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_template_addon` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_template_locale` WHERE `locale`='zhCN' AND `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_objectives_locale` WHERE `locale`='zhCN' AND `ID` BETWEEN 990000001 AND 990000015;
DELETE FROM `quest_request_items_locale` WHERE `locale`='zhCN' AND `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `quest_offer_reward_locale` WHERE `locale`='zhCN' AND `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `creature_template_locale` WHERE `locale`='zhCN' AND `entry` IN
    (244517,256418,256438,256799,256831,257558,257591,258023,258317,258570,258652,258935,
     258963,259056,259057,259254,259352,260540,260931,260993,260995,261711,262006,262169,
     263190,263367,263369,263455,264521);
DELETE FROM `gameobject_template_locale` WHERE `locale`='zhCN' AND `entry` IN (618568,623325,649370,674833);
DELETE FROM `creature_text_locale` WHERE `Locale`='zhCN' AND `CreatureID` IN (258963,259057,259254,260995,263367,263369);
DELETE FROM `creature_text` WHERE `CreatureID` IN (258963,259057,259254,260995,263367,263369);
DELETE FROM `quest_template` WHERE `ID` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `creature_queststarter` WHERE `quest` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067,96084);
DELETE FROM `creature_questender` WHERE `quest` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
DELETE FROM `gameobject_queststarter` WHERE `quest` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067,96084);
DELETE FROM `gameobject_questender` WHERE `quest` IN
    (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);

INSERT INTO `quest_template`
    (`ID`,`QuestType`,`QuestSortID`,`QuestInfoID`,`RewardNextQuest`,`RewardXPDifficulty`,`RewardXPMultiplier`,
     `RewardMoneyDifficulty`,`RewardMoneyMultiplier`,`StartItem`,`Flags`,`FlagsEx`,`AllowableRaces`,
     `LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`QuestCompletionLog`,`VerifiedBuild`,
     `RewardItem1`,`RewardAmount1`,`RewardChoiceItemID1`,`RewardChoiceItemQuantity1`,
     `RewardChoiceItemID2`,`RewardChoiceItemQuantity2`,`RewardChoiceItemID3`,`RewardChoiceItemQuantity3`,
     `ItemDrop1`,`ItemDropQuantity1`,`RewardFactionID1`,`RewardFactionValue1`) VALUES
    (94748,2,16591,0,0,5,1.0,0,1.0,0,36700168,16384,12261800583900083122,
     'Break Their Chains','Rescue five Rog''mar Scouts within the Twilight''s Shroud for Da''grosh.',
     'Those Twilight''s Hammer dogs caught us before we could properly begin our attack. I was able to fight my way out, but my warriors were not so lucky. They were dragged off by the cult''s champions and imprisoned in the fortress to the west.\n\nOrcs do not belong in cages, $c. Free my brothers and sisters, and we will show these mongrels a real fight.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,265821,5,0,0),
    (94832,2,16591,0,0,1,1.0,0,1.0,273798,36700416,0,6130900294268439629,
     'Belle''s Ring','Show the ring to Daythor Brellan.',
     'Unfortunately I haven''t had much luck with identifying the ring''s owner to bring closure to their family.\n\nPerhaps Daythor can be of assistance. He knew the others of our regiment quite well.\n\nI only hope it does not bring back unpleasant memories...',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,273798,1,0,0),
    (94861,2,16591,0,0,5,1.0,0,1.0,0,36700163,0,6130900294268439629,
     'Helping Hands','Go with Hurley to save Curly.',
     'Well, I guess that explains why Curly didn''t come back for lunch break. Looks like I have to bail him out again -- typical. The way he makes me worry, I swear, I''ll be gray in a year.\n\nCome on, we''ll have to save him ourselves, and it sounds like we don''t have much time.',
     'Go with Hurley to save Curly.','',@RIVERGLADES_VERIFIED_BUILD,0,0,274928,1,274929,1,0,0,0,0,2826,5),
    (94888,2,16591,0,0,5,1.0,0,1.0,0,36700168,0,6130900294268439629,
     'No Soldier Left Behind','Rescue five Farholde Scouts within the Twilight''s Shroud for Sergeant Riftan.',
     'If Amberhall is so impatient for her report, it would have been nice if she sent more than one $c. Must be hard work hiding in her ivory tower.\n\nYou want us to return? Help me rescue my soldiers first. You should be able to find the keys to their cages off their champions'' corpses.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,265821,5,2826,5),
    (94907,2,16591,0,94984,5,1.0,0,1.0,268646,36700160,16384,6130900294268439629,
     'A Small Favor','Summon a Twilight Thrall and capture it with Amberhall''s Soulstone.',
     'With the reagents you collected being so finely attuned to Twilight''s Hammer magic, they are perfect for a summoning ritual. Should you happen upon a conduit while you''re gallivanting about the Twilight''s Shroud, see if you can call upon one of the cult''s thralls and capture it with this soulstone for me.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2826,5),
    (94926,2,16591,1,0,6,1.0,0,1.0,266889,36700416,0,6130900294268439629,
     'Drop the Hammer','Take Komuk''s Maul to Farholde Keep as proof of the ogre''s demise.',
     'Like most ogre weaponry, this hammer is large, unwieldy, and well-worn. To you, it is of little more use than a trophy, but perhaps someone at Farholde would appreciate knowing of Komuk''s demise.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,275036,1,0,0,0,0,0,0,0,0,2826,6),
    (94927,2,16591,0,0,6,1.0,0,1.0,0,36700163,0,6130900294268439629,
     'Dunston Checks Out','Help Dunston break out of Bolder''ok then return to Watcher Cornelius.',
     'When you''re ready, I''ll unlock my shackles, and we''ll commence the escape. We''ll take the quickest route, right through the center of camp. Be prepared for a fight.\n\nOnce we''re out, I''ll return to Farholde for medical treatment. As a final favor, I ask that you update Cornelius on my whereabouts.',
     'Help Dunston break out of Bolder''ok','',@RIVERGLADES_VERIFIED_BUILD,0,0,275025,1,275023,1,275021,1,0,0,2826,6),
    (94992,2,16591,0,0,5,1.0,0,1.0,0,3145731,0,6130900294268439629,
     'Rescue Roundup','Bring the lost horse back to Wheeler''s Grange.',
     '<The horse bows its head in your direction then nudges its nose into your underarm. Wherever you go, it may follow.>',
     'Escort the lost horse to Wheeler''s Grange.','',@RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2826,5),
    (95181,2,16591,0,0,1,1.0,0,1.0,268516,33554432,0,12261800583900083122,
     'Twilight Scouting Report','Deliver Azka''s message to Krom''rosh at Rog''mar.',
     'Quiet down!\n\n<Azka snaps, adjusting her gaze in your direction.>\n\nI''ll have your head before you give away my position to the cultists. Now take this and get out of here quickly... and quietly! Krom''rosh is waiting on this report.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,268516,1,72,4),
    (95432,2,16591,0,95433,3,1.0,0,1.0,0,36700168,16384,12261800583900083122,
     'Rise Up!','Recruit five Ogre Miners.',
     'When Crag''rog hear $r-ling free ogres, Crag''og want free ogres too.\n\nWith tiny $c here, we smash Twilight together. Break them bones. Make them scream. Free ogres! Then be home in time for stew.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2782,5),
    (95602,2,16591,0,95427,5,1.0,0,1.0,0,36700168,16384,12261800583900083122,
     'Sickening Lights','Destroy five Twilight Ritual Circles found throughout the caves underneath Sunnyglade.',
     'Me hate smashing rock. All day me smash. Clubtoe hate light. Light make Clubtoe feel sick. Me want SMASH shiny pictures! But someone should.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2782,5),
    (95642,2,16591,0,0,5,1.0,0,1.0,269990,36700160,16384,6130900294268439629,
     'Abominable Magics','Absorb 25 samples into the Crystal Catalyst from cultists and ritual circles beneath Sunnyglade.',
     'I need a sample of the Twilight''s Hammer witchcraft. Take this catalyst. It''s enchanted to absorb the powers of the cult. Runes, cultists, it doesn''t matter. Just hold it aloft and it will do the rest.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2826,5),
    (95951,2,16591,0,95955,5,1.0,0,1.0,0,36700168,0,12261800583900083122,
     'Fetch ''n'' Fletch','Collect Wood Bundles from Peasant Woodpiles and fletch them into 20 Makeshift Stickin'' Spears.',
     'First we get you your own spears. Go to the human camp to de west and take their wood. Take knife with ya. You can sharpen their lumber into good spears for stickin''. Den bring ''em back.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,0,0),
    (95982,2,16591,0,0,5,1.0,0,1.0,0,3145736,0,18446744073709551615,
     'Not My Circus','Bring ten Briny Seafood Stews to Jasper Geartoggle in Powderfuse Port.',
     'Folks keep dumping their furry friends here like I know what I''m doing. Mind whipping me up some grub I can use to keep these beasties in check? If you can''t make it yourself, someone might be willing to sell you some.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2827,5),
    (96027,2,16591,0,96026,5,1.0,0,1.0,0,36700168,0,12261800583900083122,
     'Might Over Magic','Kill ten Plains Prowlers for Bal''mog in Bolder''ok.',
     'Bal trapped to annoying head. Mog follow everywhere Bal go. Bal no need Mog! Bal show fist is enough! We kill many tinies. Show Mog fist best.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2782,5),
    (96028,2,16591,0,96026,5,1.0,0,1.0,0,36700168,0,12261800583900083122,
     'Magic Over Might','Use magic on ten Plains Prowlers for Bal''mog in Bolder''ok.',
     'Bal stupid. He only want hit things. Mog smart. Mog learn magic to make Bal''mog stronger. We show Bal he stupid. We use magic.',
     '', '', @RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,2782,5),
    (96067,2,16591,0,0,4,1.0,0,1.0,0,3145987,0,18446744073709551615,
     'Rock ''em and Sock ''em','Fight G45-B4G in a stress test of Sleebo''s engine.',
     'G45-B4G holds the one working prototype of my gas-powered engine. Take him on in a fight. Don''t worry about hurting him. He can''t feel a thing!',
     'Fight G45-B4G in a stress test of Sleebo''s engine.','',@RIVERGLADES_VERIFIED_BUILD,0,0,0,0,0,0,0,0,0,0,0,0);

INSERT INTO `quest_objectives`
    (`ID`,`QuestID`,`Type`,`Order`,`StorageIndex`,`ObjectID`,`Amount`,`ConditionalAmount`,`Flags`,`Flags2`,
     `ProgressBarWeight`,`ParentObjectiveID`,`Visible`,`Description`,`VerifiedBuild`) VALUES
    (990000001,94748,0,0,0,272737,5,0,0,0,0,0,1,'Rog''mar Scout rescued',@RIVERGLADES_VERIFIED_BUILD),
    (990000002,94832,1,0,0,273798,1,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000003,94888,0,0,1,272737,5,0,0,0,0,0,1,'Farholde Scout rescued',@RIVERGLADES_VERIFIED_BUILD),
    (990000004,94907,0,0,0,271293,1,0,0,0,0,0,1,'Twilight Thrall captured',@RIVERGLADES_VERIFIED_BUILD),
    (990000005,94907,1,1,1,268646,1,0,32,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000006,94926,1,0,1,266889,1,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000007,95181,1,0,0,268516,1,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000008,95432,0,0,0,260417,5,0,0,0,0,0,1,'Ogre Miner recruited',@RIVERGLADES_VERIFIED_BUILD),
    (990000009,95602,0,0,0,272603,5,0,0,0,0,0,1,'Twilight Ritual Circle destroyed',@RIVERGLADES_VERIFIED_BUILD),
    (990000010,95642,0,0,0,262006,25,0,0,0,0,0,1,'Crystal Catalyst filled',@RIVERGLADES_VERIFIED_BUILD),
    (990000011,95642,1,1,1,269990,1,0,32,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000012,95951,1,0,0,271630,20,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000013,95982,1,0,1,274971,10,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000014,96027,1,0,0,271892,10,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD),
    (990000015,96028,0,0,0,268831,10,0,0,0,0,0,1,NULL,@RIVERGLADES_VERIFIED_BUILD);

INSERT INTO `quest_template_addon`
    (`ID`,`MaxLevel`,`AllowableClasses`,`PrevQuestID`,`NextQuestID`,`ExclusiveGroup`,`ProvidedItemCount`) VALUES
    (94748,0,0,0,0,0,0),(94832,0,0,95218,0,0,1),(94861,0,0,0,0,0,0),(94888,0,0,0,0,0,0),
    (94907,0,0,0,94984,0,1),(94926,0,0,0,0,0,0),(94927,0,0,0,0,0,0),(94992,0,0,0,0,0,0),
    (95181,0,0,0,0,0,1),(95432,0,0,95431,95433,0,0),(95602,0,0,95417,95427,0,0),
    (95642,0,0,0,0,0,1),(95951,0,0,0,95955,0,0),(95982,0,0,0,0,0,0),
    (96027,0,0,95183,96026,-96027,0),(96028,0,0,95183,96026,-96027,0),(96067,0,0,96063,0,0,0);
UPDATE `quest_template` SET `RewardNextQuest`=0 WHERE `ID`=95183;
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID`=96026;

INSERT INTO `quest_classic_level` (`ID`,`QuestLevel`,`MinLevel`,`MaxLevel`) VALUES
    (94748,44,38,0),(94832,58,54,0),(94861,39,36,0),(94888,44,38,0),(94907,44,36,0),
    (94926,45,38,0),(94927,44,38,0),(94992,38,36,0),(95181,42,36,0),(95432,43,36,0),
    (95602,40,36,0),(95642,40,36,0),(95951,38,36,0),(95982,38,36,0),(96027,41,38,0),
    (96028,40,38,0),(96067,40,36,0);
INSERT INTO `quest_template_classic_level` (`ID`,`LevelType`,`QuestLevel`)
    SELECT `ID`,2,`QuestLevel` FROM `quest_classic_level`
    WHERE `ID` IN (94748,94832,94861,94888,94907,94926,94927,94992,95181,95432,95602,95642,95951,95982,96027,96028,96067);
INSERT INTO `quest_classic_money` (`ID`,`RewardMoney`,`RewardMoneyMaxLevel`) VALUES
    (94992,2000,0),(95951,2000,0);

INSERT INTO `quest_request_items` (`ID`,`CompletionText`,`VerifiedBuild`) VALUES
    (94748,'The Twilight''s Hammer still holds our people.',@RIVERGLADES_VERIFIED_BUILD),
    (94832,'Have you shown the ring to Daythor?',@RIVERGLADES_VERIFIED_BUILD),
    (94861,'Curly is still out there.',@RIVERGLADES_VERIFIED_BUILD),
    (94888,'Find my soldiers. Every one counts.',@RIVERGLADES_VERIFIED_BUILD),
    (94907,'You have the soulstone. Bring me the thrall.',@RIVERGLADES_VERIFIED_BUILD),
    (94926,'That maul should convince them.',@RIVERGLADES_VERIFIED_BUILD),
    (94927,'Dunston needs to get clear of the camp.',@RIVERGLADES_VERIFIED_BUILD),
    (94992,'Where is that horse?',@RIVERGLADES_VERIFIED_BUILD),
    (95181,'Krom''rosh is waiting for that report.',@RIVERGLADES_VERIFIED_BUILD),
    (95432,'Free the miners. Smash Twilight!',@RIVERGLADES_VERIFIED_BUILD),
    (95602,'Smash the shiny pictures!',@RIVERGLADES_VERIFIED_BUILD),
    (95642,'The catalyst must be completely filled.',@RIVERGLADES_VERIFIED_BUILD),
    (95951,'We need all twenty spears.',@RIVERGLADES_VERIFIED_BUILD),
    (95982,'These animals are still hungry.',@RIVERGLADES_VERIFIED_BUILD),
    (96027,'Show Mog that fists are stronger!',@RIVERGLADES_VERIFIED_BUILD),
    (96028,'Show Bal that magic is stronger!',@RIVERGLADES_VERIFIED_BUILD),
    (96067,'The stress test is not finished.',@RIVERGLADES_VERIFIED_BUILD);
INSERT INTO `quest_offer_reward` (`ID`,`RewardText`,`VerifiedBuild`) VALUES
    (94748,'Our warriors are free. The Twilight will answer for this.',@RIVERGLADES_VERIFIED_BUILD),
    (94832,'I remember this ring. Thank you for bringing it to me.',@RIVERGLADES_VERIFIED_BUILD),
    (94861,'Things could''ve gone much worse if you hadn''t been there. Thanks for looking out for him.',@RIVERGLADES_VERIFIED_BUILD),
    (94888,'A single soldier can be the difference between us maintaining this position and the entire valley being overrun.',@RIVERGLADES_VERIFIED_BUILD),
    (94907,'A little worse for wear, but this will make an excellent servant!',@RIVERGLADES_VERIFIED_BUILD),
    (94926,'Komuk''s maul is proof enough. Well done.',@RIVERGLADES_VERIFIED_BUILD),
    (94927,'Dunston is safe. Thank you for seeing him through.',@RIVERGLADES_VERIFIED_BUILD),
    (94992,'There you are, old friend. You had me worried.',@RIVERGLADES_VERIFIED_BUILD),
    (95181,'This report will help us plan our next move.',@RIVERGLADES_VERIFIED_BUILD),
    (95432,'Free ogres! Big stew now!',@RIVERGLADES_VERIFIED_BUILD),
    (95602,'No more sick light. Good smashing.',@RIVERGLADES_VERIFIED_BUILD),
    (95642,'The catalyst is brimming with power. This will help Farholde.',@RIVERGLADES_VERIFIED_BUILD),
    (95951,'Good work. These spears will stick just fine.',@RIVERGLADES_VERIFIED_BUILD),
    (95982,'That should keep the animals fed for a while.',@RIVERGLADES_VERIFIED_BUILD),
    (96027,'Mog admit... fists work.',@RIVERGLADES_VERIFIED_BUILD),
    (96028,'Bal admit... magic work.',@RIVERGLADES_VERIFIED_BUILD),
    (96067,'Great test! I got all the notes I needed.',@RIVERGLADES_VERIFIED_BUILD);

INSERT INTO `quest_template_locale`
    (`ID`,`locale`,`LogTitle`,`LogDescription`,`QuestDescription`,`AreaDescription`,`VerifiedBuild`) VALUES
    (94748,'zhCN','斩断锁链','为达格罗什解救暮光之帷内的5名洛格玛斥候。','暮光之锤的杂种伏击了我们。我的战士们被邪教的勇士拖走，关进了西边的要塞。\n\n兽人不该被关在牢笼里，$c。去解救我的兄弟姐妹。','',71139),
    (94832,'zhCN','贝尔的戒指','把戒指交给戴索尔·布雷兰。','我一直没能确认这枚戒指主人的身份，无法让他们的家人得到慰藉。\n\n也许戴索尔能帮上忙。他很熟悉我们团里的战友。\n\n我只希望这不会勾起他痛苦的回忆……','',71139),
    (94861,'zhCN','互帮互助','和赫利一起去救柯里。','看来柯里午休时没回来，这又是典型的“柯里作风”。\n\n我们得亲自去救他，而且时间已经不多了。','和赫利一起去营救柯里。',71139),
    (94888,'zhCN','不抛弃任何士兵','为里夫坦中士解救暮光之帷内的5名法霍德斥候。','每次尝试联系法霍德要塞，信使都会被暮光之锤俘虏。我们不能让更多士兵冒险，也不能任由我的人被关在里面。\n\n你应该能从敌方勇士身上找到牢笼钥匙。','',71139),
    (94907,'zhCN','一个小忙','从暮光之帷中的导管召唤一名暮光奴仆，并用安伯霍尔的灵魂石将其捕获。','你收集的试剂与暮光之锤的魔法十分契合，足以用于召唤仪式。\n\n在暮光之帷找到能量导管时，用这块灵魂石召唤并捕获一名邪教仆从。','',71139),
    (94926,'zhCN','重锤陨落','将科穆克的巨槌带到法霍德要塞。','这把巨槌巨大、笨重，而且磨损严重。除了作为战利品外，它似乎没有别的用处，但法霍德的人或许会想知道科穆克已经死了。','',71139),
    (94927,'zhCN','邓斯顿脱身','帮助邓斯顿逃出博尔德罗克，然后向守望者科尼利厄斯复命。','准备好以后，我会解开镣铐。我们要从营地中心走最快的路线出去，做好战斗准备。\n\n逃出去后请替我向科尼利厄斯报平安。','帮助邓斯顿逃出博尔德罗克。',71139),
    (94992,'zhCN','找回马匹','将走失的马带回惠勒的垦野。','<这匹马朝你低下头，又用鼻子蹭了蹭你的腋下。无论你去哪里，它似乎都会跟着你。>','将走失的马护送到惠勒的垦野。',71139),
    (95181,'zhCN','暮光侦察报告','将阿兹卡的消息送到洛格玛的克罗姆洛什。','安静！\n\n<阿兹卡突然转向你。>\n\n别让邪教徒发现我的位置。带上这份报告，尽快交给洛格玛的克罗姆洛什。','',71139),
    (95432,'zhCN','起义！','招募5名食人魔矿工。','克拉格罗格听说小小$c解救了食人魔，也要解救食人魔。\n\n我们一起砸碎暮光，救出食人魔，然后赶回家喝炖汤！','',71139),
    (95602,'zhCN','令人作呕的光','摧毁阳光林地下方洞穴中的5个暮光仪式法阵。','棍趾讨厌那些发光的石头。光让棍趾恶心。\n\n棍趾想砸碎那些闪亮的画。你去帮棍趾砸！','',71139),
    (95642,'zhCN','可憎的魔法','从暮光之锤教徒和仪式法阵中为水晶催化剂收集25份样本。','我需要一份暮光之锤巫术的样本。拿着这个催化剂，它能吸收邪教的力量。符文也好，教徒也好，只要把它高高举起就行。','',71139),
    (95951,'zhCN','收集与削制','从农夫木柴堆收集木材，并制成20把简易穿刺长矛。','兽人善于挥斧，人类没看见你就把他们捅个对穿才是猎头者的本事。\n\n去西边的人类营地拿走他们的木头，把它们削成好用的长矛，再带回来。','',71139),
    (95982,'zhCN','不是我的马戏团','将10份咸水海鲜炖肉交给贾斯珀·轮拨。','总有人把马、狼之类的动物丢在这里，又在它们死掉或跑掉时怪我。\n\n帮我弄点吃的，好让这些家伙安分一点。你不会做的话，也许有人愿意卖给你。','',71139),
    (96027,'zhCN','力量胜于魔法','为博尔德罗克的巴尔莫格击杀10只平原徘徊狮。','巴尔说魔法最强，可巴尔离不开莫格。\n\n巴尔不需要莫格！巴尔的拳头才最强！我们杀掉许多小东西，让莫格看看拳头才是最好的。','',71139),
    (96028,'zhCN','魔法胜于力量','对10只平原徘徊狮施放魔法。','巴尔很蠢，只会用拳头。莫格聪明，莫格会用魔法。\n\n我们使用魔法，让巴尔看看莫格才是更强的那个！','',71139),
    (96067,'zhCN','摇滚与重击','帮助斯里波测试他的造物。','G45-B4G的胸腔里装着我唯一能运转的气动引擎原型机。\n\n我需要一次压力测试。你愿意和它打一场吗？别担心会弄伤它，它感觉不到疼。','在斯里波引擎的压力测试中与G45-B4G战斗。',71139);

INSERT INTO `quest_objectives_locale` (`ID`,`locale`,`QuestId`,`StorageIndex`,`Description`,`VerifiedBuild`) VALUES
    (990000001,'zhCN',94748,0,'解救洛格玛斥候',71139),
    (990000003,'zhCN',94888,1,'营救法霍德斥候',71139),
    (990000004,'zhCN',94907,0,'俘获暮光奴仆',71139),
    (990000008,'zhCN',95432,0,'招募食人魔矿工',71139),
    (990000009,'zhCN',95602,0,'摧毁暮光仪式法阵',71139),
    (990000010,'zhCN',95642,0,'装满水晶催化剂',71139);

INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`,`VerifiedBuild`) VALUES
    (94748,'zhCN','暮光之锤还关着我们的人。',71139),(94832,'zhCN','你把戒指交给戴索尔了吗？',71139),
    (94861,'zhCN','柯里还在外面。',71139),(94888,'zhCN','找到我的士兵。每一个都很重要。',71139),
    (94907,'zhCN','你有灵魂石。把奴仆带给我。',71139),(94926,'zhCN','那把巨槌足以证明一切。',71139),
    (94927,'zhCN','邓斯顿必须离开营地。',71139),(94992,'zhCN','那匹马在哪里？',71139),
    (95181,'zhCN','克罗姆洛什正在等那份报告。',71139),(95432,'zhCN','救出矿工！砸碎暮光！',71139),
    (95602,'zhCN','砸碎那些恶心的光！',71139),(95642,'zhCN','催化剂必须完全装满。',71139),
    (95951,'zhCN','我们需要全部20把长矛。',71139),(95982,'zhCN','这些动物还饿着呢。',71139),
    (96027,'zhCN','让莫格看看拳头才更强！',71139),(96028,'zhCN','让巴尔看看魔法才更强！',71139),
    (96067,'zhCN','压力测试还没有结束。',71139);

INSERT INTO `quest_offer_reward_locale` (`ID`,`locale`,`RewardText`,`VerifiedBuild`) VALUES
    (94748,'zhCN','战士们自由了。暮光之锤会为此付出代价。',71139),
    (94832,'zhCN','我认得这枚戒指。谢谢你把它带给我。',71139),
    (94861,'zhCN','就算他是个笨蛋，柯里也是好工人。要不是你在，他可能会出更大的事。',71139),
    (94888,'zhCN','一个士兵或许就能决定整座山谷是否沦陷。你救回的每一个人都很重要。',71139),
    (94907,'zhCN','虽然有些狼狈，但这会成为一名出色的仆从！',71139),
    (94926,'zhCN','这把巨槌就是最好的证据。干得好。',71139),
    (94927,'zhCN','邓斯顿安全了。谢谢你陪他走过来。',71139),
    (94992,'zhCN','你回来了，老伙计。你可把我担心坏了。',71139),
    (95181,'zhCN','这份报告会帮助我们制定下一步行动。',71139),
    (95432,'zhCN','食人魔自由了！现在可以喝大锅炖了！',71139),
    (95602,'zhCN','没有恶心的光了。砸得好！',71139),
    (95642,'zhCN','催化剂里充满了能量。这会帮到法霍德。',71139),
    (95951,'zhCN','干得好。这些长矛捅起人来一定很顺手。',71139),
    (95982,'zhCN','这些东西够它们吃上一阵了。',71139),
    (96027,'zhCN','莫格承认……拳头管用。',71139),(96028,'zhCN','巴尔承认……魔法管用。',71139),
    (96067,'zhCN','测试太棒了！我要记下所有数据。',71139);

INSERT INTO `creature_queststarter` (`id`,`quest`,`VerifiedBuild`) VALUES
    (258570,94748,0),(244517,94832,0),(258963,94861,0),(258023,94888,0),(257591,94907,0),
    (259057,94927,0),(259254,94992,0),(260993,95432,0),(260931,95602,0),
    (256831,95642,0),(263190,95951,0),(260540,95982,0),(263455,96027,0),(263455,96028,0),(263367,96067,0),
    (262031,96084,0);
INSERT INTO `creature_questender` (`id`,`quest`,`VerifiedBuild`) VALUES
    (258570,94748,0),(264521,94832,0),(256438,94861,0),(258023,94888,0),(257591,94907,0),
    (257558,94926,0),(259352,94927,0),(258317,94992,0),(256418,95181,0),(260993,95432,0),
    (260931,95602,0),(256831,95642,0),(263190,95951,0),(260540,95982,0),(263455,96027,0),
    (263455,96028,0),(263367,96067,0);

UPDATE `creature_template` SET `npcflag`=`npcflag`|2,`ScriptName`=
    CASE WHEN `entry` IN (258963,259057,259254) THEN 'classic_npc_forever_riverglades_escort' ELSE `ScriptName` END
    WHERE `entry` IN (256418,256831,257558,257591,258023,258317,258570,258963,259057,259254,
                      259352,260540,260931,260993,263190,263367,263455,264521);
UPDATE `creature_template` SET `npcflag`=`npcflag`|128 WHERE `entry`=260540;
UPDATE `creature_template` SET `npcflag`=`npcflag`|1,`ScriptName`='classic_npc_forever_riverglades_ogre_miner',
    `KillCredit1`=260417 WHERE `entry`=260995;
UPDATE `creature_template` SET `ScriptName`='classic_npc_forever_sleebo_fizzlespout' WHERE `entry`=263367;
UPDATE `creature_template` SET `ScriptName`='classic_npc_forever_g45_b4g',`faction`=35,`KillCredit1`=0 WHERE `entry`=263369;
UPDATE `creature_template` SET `KillCredit1`=272603,`faction`=14 WHERE `entry`=262006;
DELETE FROM `spell_script_names` WHERE `ScriptName`='classic_spell_forever_crystal_catalyst';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (1287557,'classic_spell_forever_crystal_catalyst');

INSERT INTO `creature_template_locale` (`entry`,`locale`,`Name`,`Title`,`VerifiedBuild`) VALUES
    (244517,'zhCN','赛菲拉·永辉',NULL,71139),(256418,'zhCN','克罗姆罗什',NULL,71139),
    (256438,'zhCN','哈利根·特纳','工头',71139),(256799,'zhCN','暮光勇士',NULL,71139),
    (256831,'zhCN','学徒克莱尔',NULL,71139),(257558,'zhCN','德玛尔·布兰特','骑士指挥官',71139),
    (257591,'zhCN','艾什·安伯霍尔',NULL,71139),(258023,'zhCN','里夫坦中士',NULL,71139),
    (258317,'zhCN','本吉·惠勒',NULL,71139),(258570,'zhCN','达格罗什',NULL,71139),
    (258652,'zhCN','暮光奴仆',NULL,71139),(258935,'zhCN','柯里',NULL,71139),
    (258963,'zhCN','赫利',NULL,71139),(259056,'zhCN','科穆克',NULL,71139),
    (259057,'zhCN','邓斯顿·威利斯',NULL,71139),(259254,'zhCN','走失的马',NULL,71139),
    (259352,'zhCN','科尼利厄斯','守望者',71139),(260540,'zhCN','贾斯珀·轮拨',NULL,71139),
    (260931,'zhCN','棍趾',NULL,71139),(260993,'zhCN','克拉格罗格',NULL,71139),
    (260995,'zhCN','食人魔矿工',NULL,71139),(261711,'zhCN','被强化的蛮兵',NULL,71139),
    (262006,'zhCN','暮光仪式法阵',NULL,71139),(262169,'zhCN','暮光仪式师',NULL,71139),
    (263190,'zhCN','塔恩加尼',NULL,71139),(263367,'zhCN','斯里波·菲兹斯波特',NULL,71139),
    (263369,'zhCN','G45-B4G',NULL,71139),(263455,'zhCN','巴尔莫格',NULL,71139),
    (264521,'zhCN','戴索尔·布雷兰',NULL,71139);
INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`castBarCaption`,`unk1`,`VerifiedBuild`) VALUES
    (618568,'zhCN','暮光牢笼','','',71139),(623325,'zhCN','邪能导管','','',71139),(649370,'zhCN','淡水喷口','','',71139),
    (674833,'zhCN','农夫木柴堆','','',71139);

INSERT INTO `creature_text`
    (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`SoundPlayType`,
     `BroadcastTextId`,`TextRange`,`comment`) VALUES
    (258963,0,0,'Come on, Curly is just ahead!',12,0,100,0,0,0,0,0,0,'Hurley - Riverglades escort start'),
    (258963,1,0,'There he is. Curly, we are here!',12,0,100,0,0,0,0,0,0,'Hurley - Curly rescued'),
    (259057,0,0,'Stay close. We are going straight through the camp.',12,0,100,0,0,0,0,0,0,'Dunston - escape start'),
    (259057,1,0,'I can make it to Farholde from here. Thank you!',12,0,100,0,0,0,0,0,0,'Dunston - escape complete'),
    (259254,0,0,'<The lost horse nickers and follows you.>',16,0,100,0,0,0,0,0,0,'Lost Horse - escort start'),
    (259254,1,0,'<The lost horse trots toward Benjy Wheeler.>',16,0,100,0,0,0,0,0,0,'Lost Horse - escort complete'),
    (260995,0,0,'Big work done. I follow Crag''rog!',12,0,100,0,0,0,0,0,0,'Ogre Miner - recruited'),
    (263367,0,0,'All right, G45! Give us everything you have.',12,0,100,0,0,0,0,0,0,'Sleebo - duel start'),
    (263369,0,0,'Stress test protocol engaged.',12,0,100,0,0,0,0,0,0,'G45-B4G - duel start'),
    (263369,1,0,'Test complete. Returning to standby.',12,0,100,0,0,0,0,0,0,'G45-B4G - duel complete');
INSERT INTO `creature_text_locale` (`CreatureID`,`GroupID`,`ID`,`Locale`,`Text`) VALUES
    (258963,0,0,'zhCN','快点，柯里就在前面！'),(258963,1,0,'zhCN','找到你了！柯里，我们来了！'),
    (259057,0,0,'zhCN','紧跟着我。我们要直接穿过营地。'),(259057,1,0,'zhCN','从这里我自己就能回法霍德了。谢谢你！'),
    (259254,0,0,'zhCN','<走失的马轻轻打着鼻息，跟在你身后。>'),
    (259254,1,0,'zhCN','<走失的马向本吉·惠勒小跑过去。>'),
    (260995,0,0,'zhCN','活干完了。我跟克拉格罗格走！'),
    (263367,0,0,'zhCN','好了，G45！让我们看看你的极限。'),
    (263369,0,0,'zhCN','压力测试程序已启动。'),(263369,1,0,'zhCN','测试完成。返回待机状态。');

-- Quest item sources.
UPDATE `creature_template_difficulty` SET `LootID`=259056 WHERE `Entry`=259056 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=259056 AND `ItemType`=0 AND `Item`=266889;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
    VALUES (259056,0,266889,100,1,1,0,1,1,'Komuk - quest 94926');
UPDATE `creature_template_difficulty` SET `LootID`=256799 WHERE `Entry`=256799 AND `DifficultyID`=0 AND `LootID`=0;
DELETE FROM `creature_loot_template` WHERE `Entry`=256799 AND `ItemType`=0 AND `Item`=265821;
INSERT INTO `creature_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
    VALUES (256799,0,265821,100,1,1,0,1,1,'Twilight Champion - quests 94748 and 94888');
DELETE FROM `npc_vendor` WHERE `entry`=260540 AND `item`=274971;
INSERT INTO `npc_vendor` (`entry`,`slot`,`item`,`maxcount`,`incrtime`,`ExtendedCost`,`type`,`VerifiedBuild`)
    VALUES (260540,0,274971,0,0,0,1,@RIVERGLADES_VERIFIED_BUILD);

-- Peasant Woodpiles become repeatable quest chests.
UPDATE `gameobject_template` SET `type`=3,`Data0`=0,`Data1`=674833,`Data2`=1,`Data3`=0,
    `Data4`=0,`Data5`=0,`Data6`=0,`Data7`=0,`Data8`=95951,`Data9`=0,`Data10`=0
    WHERE `entry`=674833;
DELETE FROM `gameobject_loot_template` WHERE `Entry`=674833;
INSERT INTO `gameobject_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`)
    VALUES (674833,0,271630,100,1,1,0,1,1,'Peasant Woodpile - quest 95951');

-- Inferred spawns needed by the live mechanics.
DELETE FROM `creature` WHERE `guid` BETWEEN 922100000 AND 922100099;
DELETE FROM `gameobject` WHERE `guid` BETWEEN 922100000 AND 922100099;
DELETE FROM `gameobject_template` WHERE `entry`=623325;
INSERT INTO `gameobject_template`
    (`entry`,`type`,`displayId`,`name`,`size`,`Data0`,`Data22`,`Data26`,`VerifiedBuild`)
    VALUES (623325,10,74331,'Unholy Conduit',1.2,4337,151409,1,71139);
INSERT INTO `creature`
    (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
     `modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`wander_distance`,
     `currentwaypoint`,`curHealthPct`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
    (922100000,263369,0,0,0,'0',0,0,0,-1,0,0,-8034.00,-5194.00,41.45,1.57,60,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,-1),
    (922100001,258652,0,0,0,'0',0,0,0,-1,0,0,-8005.90,-3193.20,168.00,0.00,300,0,0,100,0,NULL,NULL,NULL,NULL,'',NULL,-1),
    (922100002,258652,0,0,0,'0',0,0,0,-1,0,0,-7970.00,-3250.00,167.00,1.57,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,-1),
    (922100003,258652,0,0,0,'0',0,0,0,-1,0,0,-7890.00,-3360.00,164.00,3.14,300,5,0,100,1,NULL,NULL,NULL,NULL,'',NULL,-1);

INSERT INTO `gameobject`
    (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,
     `position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,
     `spawntimesecs`,`animprogress`,`state`,`ScriptName`,`StringId`,`VerifiedBuild`) VALUES
    (922100000,618568,0,0,0,'0',0,0,0,-1,-7932.70,-3301.40,165.00,0,0,0,0,1,300,255,1,'',NULL,-1),
    (922100001,618568,0,0,0,'0',0,0,0,-1,-7846.70,-3270.90,164.50,1.0,0,0,0.479426,0.877583,300,255,1,'',NULL,-1),
    (922100002,618568,0,0,0,'0',0,0,0,-1,-7802.20,-3140.10,165.00,2.0,0,0,0.841471,0.540302,300,255,1,'',NULL,-1),
    (922100003,618568,0,0,0,'0',0,0,0,-1,-7722.20,-3224.00,167.00,3.0,0,0,0.997495,0.070737,300,255,1,'',NULL,-1),
    (922100004,618568,0,0,0,'0',0,0,0,-1,-7890.00,-3180.00,166.00,4.0,0,0,0.909297,-0.416147,300,255,1,'',NULL,-1),
    (922100005,674833,0,0,0,'0',0,0,0,-1,-8545.00,-3860.00,18.00,0,0,0,0,1,120,255,1,'',NULL,-1),
    (922100006,674833,0,0,0,'0',0,0,0,-1,-8525.00,-3865.00,18.00,1.0,0,0,0.479426,0.877583,120,255,1,'',NULL,-1),
    (922100007,674833,0,0,0,'0',0,0,0,-1,-8510.00,-3880.00,18.00,2.0,0,0,0.841471,0.540302,120,255,1,'',NULL,-1),
    (922100008,674833,0,0,0,'0',0,0,0,-1,-8490.00,-3890.00,18.00,3.0,0,0,0.997495,0.070737,120,255,1,'',NULL,-1),
    (922100009,674833,0,0,0,'0',0,0,0,-1,-8470.00,-3900.00,17.00,4.0,0,0,0.909297,-0.416147,120,255,1,'',NULL,-1),
    (922100010,674833,0,0,0,'0',0,0,0,-1,-8760.00,-4125.00,13.00,5.0,0,0,0.598472,-0.801153,120,255,1,'',NULL,-1),
    (922100011,674833,0,0,0,'0',0,0,0,-1,-8745.00,-4140.00,13.00,0.5,0,0,0.247404,0.968912,120,255,1,'',NULL,-1),
    (922100012,674833,0,0,0,'0',0,0,0,-1,-8730.00,-4155.00,14.00,1.5,0,0,0.681639,0.731688,120,255,1,'',NULL,-1),
    (922100013,649370,0,0,0,'0',0,0,0,-1,-7556.95,-4601.85,14.74,0,0,0,0,1,120,255,1,'',NULL,-1),
    (922100014,649370,0,0,0,'0',0,0,0,-1,-7541.75,-4641.13,13.58,1.0,0,0,0.479426,0.877583,120,255,1,'',NULL,-1),
    (922100015,649370,0,0,0,'0',0,0,0,-1,-7528.49,-4661.99,14.07,2.0,0,0,0.841471,0.540302,120,255,1,'',NULL,-1),
    (922100016,649370,0,0,0,'0',0,0,0,-1,-7555.33,-4673.63,11.54,3.0,0,0,0.997495,0.070737,120,255,1,'',NULL,-1),
    (922100017,649370,0,0,0,'0',0,0,0,-1,-7512.33,-4691.09,11.66,4.0,0,0,0.909297,-0.416147,120,255,1,'',NULL,-1),
    (922100018,649370,0,0,0,'0',0,0,0,-1,-7485.49,-4721.64,12.12,5.0,0,0,0.598472,-0.801153,120,255,1,'',NULL,-1),
    (922100019,623325,0,0,0,'0',0,0,0,-1,-8005.90,-3193.20,168.00,0,0,0,0,1,300,255,1,'',NULL,-1),
    (922100020,623325,0,0,0,'0',0,0,0,-1,-7970.00,-3250.00,167.00,1.57,0,0,0.707107,0.707107,300,255,1,'',NULL,-1),
    (922100021,623325,0,0,0,'0',0,0,0,-1,-7890.00,-3360.00,164.00,3.14,0,0,1,0,300,255,1,'',NULL,-1);

