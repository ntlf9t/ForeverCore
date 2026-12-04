-- Microcrystal Contamination (87494), Simplified Chinese localization.
-- Existing non-empty locale fields are updated by key; safe to run again.

START TRANSACTION;

INSERT INTO `quest_template_locale`
    (`ID`, `locale`, `LogTitle`, `LogDescription`, `QuestDescription`, `AreaDescription`,
     `PortraitGiverText`, `PortraitGiverName`, `PortraitTurnInText`, `PortraitTurnInName`,
     `QuestCompletionLog`, `VerifiedBuild`)
VALUES
    (87494, 'zhCN', '微晶污染', '将晶化鳞片带给寻路者托尔瓦。',
     '这片鳞片比其他鳞片更具反光性和虹彩，仿佛其中嵌入了许多微小晶粒。\n\n寻路者托尔瓦也许能看出其中的门道。',
     NULL, NULL, NULL, NULL, NULL, NULL, 71037)
ON DUPLICATE KEY UPDATE
    `LogTitle` = VALUES(`LogTitle`),
    `LogDescription` = VALUES(`LogDescription`),
    `QuestDescription` = VALUES(`QuestDescription`),
    `AreaDescription` = COALESCE(VALUES(`AreaDescription`), `AreaDescription`),
    `PortraitGiverText` = COALESCE(VALUES(`PortraitGiverText`), `PortraitGiverText`),
    `PortraitGiverName` = COALESCE(VALUES(`PortraitGiverName`), `PortraitGiverName`),
    `PortraitTurnInText` = COALESCE(VALUES(`PortraitTurnInText`), `PortraitTurnInText`),
    `PortraitTurnInName` = COALESCE(VALUES(`PortraitTurnInName`), `PortraitTurnInName`),
    `QuestCompletionLog` = COALESCE(VALUES(`QuestCompletionLog`), `QuestCompletionLog`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

INSERT INTO `quest_objectives_locale`
    (`ID`, `locale`, `QuestId`, `StorageIndex`, `Description`, `VerifiedBuild`)
VALUES
    (477434, 'zhCN', 87494, 0, '晶化鳞片', 71037)
ON DUPLICATE KEY UPDATE
    `QuestId` = VALUES(`QuestId`),
    `StorageIndex` = VALUES(`StorageIndex`),
    `Description` = VALUES(`Description`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

INSERT INTO `quest_request_items_locale`
    (`ID`, `locale`, `CompletionText`, `VerifiedBuild`)
VALUES
    (87494, 'zhCN', '安戈洛环形山的自然最为狂野，也最不受约束。', 71037)
ON DUPLICATE KEY UPDATE
    `CompletionText` = VALUES(`CompletionText`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

INSERT INTO `quest_offer_reward_locale`
    (`ID`, `locale`, `RewardText`, `VerifiedBuild`)
VALUES
    (87494, 'zhCN',
     '你发现的这片鳞片真奇怪！\n\n看起来这头生物摄入了太多晶尘，导致鳞片层开始被晶体浸染。这很可能是因为它在一块破碎晶体附近进食，晶尘先是混入植物，随后被它吞下。\n\n我猜想，摄入更大剂量会产生显著而明显的效果。好在这头野兽没有吃下太多。\n\n我会把它加入我的收藏。',
     71037)
ON DUPLICATE KEY UPDATE
    `RewardText` = VALUES(`RewardText`),
    `VerifiedBuild` = VALUES(`VerifiedBuild`);

COMMIT;
