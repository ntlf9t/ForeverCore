-- Community translations; preserve existing translations when present.
START TRANSACTION;

INSERT INTO `quest_request_items_locale` (`ID`,`locale`,`CompletionText`) VALUES
(92592,'zhCN','不消灭复生者，我们就永远无法安全！'),
(92594,'zhCN','<你发现那位精灵正在翻找一箱小型工程零件。>'),
(92609,'zhCN','你找到那些漂亮的长羽毛了吗，嗯？'),
(92960,'zhCN','找到什么奇怪的东西了吗？'),
(93197,'zhCN','看起来你有东西要给我！'),
(93269,'zhCN','你完成这趟旅程了吗？'),
(93406,'zhCN','丢失的邮件找得怎么样了？我打赌它们就在这附近山丘上的雪人手里！'),
(93407,'zhCN','为了确保未来的安全，现在被荆棘扎一下只算是小小的代价。'),
(93422,'zhCN','我们必须阻止黑棘德鲁伊扩大荒野之王的势力范围！'),
(93444,'zhCN','甘苏罗克既凶猛又充满毒害。你绝不能犹豫。'),
(93521,'zhCN','那是什么书？'),
(93615,'zhCN','你找到我的幼崽了吗？'),
(93759,'zhCN','采集食材的事怎么样了？'),
(93825,'zhCN','树皮下部周围有阴影的树木，藏着最多的月幕苔藓。'),
(93827,'zhCN','鹰身人的魔法原始而粗犷，贤者可以将其塑造利用。'),
(93830,'zhCN','如果需要，你可以在池塘边喝水，只要回来之前把水袋重新装满就好。'),
(93831,'zhCN','在宽阔的山坡上，如果黑影向你逼近，快弯腰躲起来！'),
(93833,'zhCN','猫头鹰虽然优雅宁静，却能在瞬间凶猛地夺走生命。保持警惕！'),
(93834,'zhCN','不踩到它们就很难看见——可一踩上去，它们又迅速逃走！'),
(95107,'zhCN','酋长不会独自应战。带上你自己的守卫和同伴来帮忙战斗。')
ON DUPLICATE KEY UPDATE `CompletionText`=IF(COALESCE(`CompletionText`,'')='',VALUES(`CompletionText`),`CompletionText`);

COMMIT;
