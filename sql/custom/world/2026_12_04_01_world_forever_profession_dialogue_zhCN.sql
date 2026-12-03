-- Chinese gossip options used by the profession-specialization quest NPCs.
-- These two options have no BroadcastText id, so a direct gossip locale is required.
-- Safe to run again.

DELETE FROM `gossip_menu_option_locale`
WHERE `Locale`='zhCN'
  AND (`MenuID`,`OptionID`) IN ((3068,3),(3069,3));
INSERT INTO `gossip_menu_option_locale` (`MenuID`,`OptionID`,`Locale`,`OptionText`,`BoxText`) VALUES
(3068,3,'zhCN','我想接受训练。',''),
(3069,3,'zhCN','我想接受训练。','');
