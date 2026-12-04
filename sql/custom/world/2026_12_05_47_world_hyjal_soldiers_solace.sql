-- Soldier's Solace ends at the Battle Cache. Its unknown spirit event is approximated by interacting with the cache.
UPDATE `gameobject_template` SET `ScriptName`='classic_go_forever_battle_cache' WHERE `entry`=613848;
DELETE FROM `creature_questender` WHERE `id`=265375 AND `quest`=96558;
DELETE FROM `gameobject_questender` WHERE `id`=613848 AND `quest`=96558;
INSERT INTO `gameobject_questender` (`id`,`quest`,`VerifiedBuild`) VALUES (613848,96558,0);
