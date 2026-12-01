-- Keep NPC text fallback behavior consistent by clearing probabilities without a BroadcastText record.
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=2953 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=2955 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=2956 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=2957 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=8321 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=10128 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=11128 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability1`=0 WHERE `ID`=11428 AND `Probability1`>0 AND `BroadcastTextID1`=0;
UPDATE `npc_text` SET `Probability2`=0 WHERE `ID`=11428 AND `Probability2`>0 AND `BroadcastTextID2`=0;
UPDATE `npc_text` SET `Probability3`=0 WHERE `ID`=11428 AND `Probability3`>0 AND `BroadcastTextID3`=0;
UPDATE `npc_text` SET `Probability4`=0 WHERE `ID`=11428 AND `Probability4`>0 AND `BroadcastTextID4`=0;
UPDATE `npc_text` SET `Probability5`=0 WHERE `ID`=11428 AND `Probability5`>0 AND `BroadcastTextID5`=0;
UPDATE `npc_text` SET `Probability6`=0 WHERE `ID`=11428 AND `Probability6`>0 AND `BroadcastTextID6`=0;
UPDATE `npc_text` SET `Probability7`=0 WHERE `ID`=11428 AND `Probability7`>0 AND `BroadcastTextID7`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=13157 AND `Probability0`>0 AND `BroadcastTextID0`=0;
UPDATE `npc_text` SET `Probability0`=0 WHERE `ID`=14330 AND `Probability0`>0 AND `BroadcastTextID0`=0;
