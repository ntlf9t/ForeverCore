-- Forever Tracker 2026-12-03 instance templates verified against extracted server maps.
-- Test-only maps 13/29/44 and map 3109 without terrain are excluded.

DROP TEMPORARY TABLE IF EXISTS `forever_tracker_instance_1203`;
CREATE TEMPORARY TABLE `forever_tracker_instance_1203` (`map` INT UNSIGNED NOT NULL PRIMARY KEY, `parent` INT UNSIGNED NOT NULL);
INSERT INTO `forever_tracker_instance_1203` (`map`,`parent`) VALUES
(169,0), -- Emerald Dream
(2720,0), -- The Searing Basin
(2784,0), -- Demon Fall Canyon
(2789,0), -- The Tainted Scar
(2791,0), -- Storm Cliffs
(2804,0), -- The Crystal Vale
(2806,0), -- Shadow Hold
(2807,0), -- Burning of Andorhal
(2817,0), -- Starfall Barrow Den
(2832,0), -- Nightmare Grove
(2853,0), -- Deadwind Pass
(2856,0), -- Scarlet Enclave
(2875,0), -- Karazhan Crypts
(2902,0), -- The Scarab Dais
(2921,0); -- Naxxramas
INSERT INTO `instance_template` (`map`,`parent`,`script`)
SELECT src.`map`,src.`parent`,'' FROM `forever_tracker_instance_1203` src
WHERE NOT EXISTS (SELECT 1 FROM `instance_template` dst WHERE dst.`map`=src.`map`);
DROP TEMPORARY TABLE `forever_tracker_instance_1203`;
