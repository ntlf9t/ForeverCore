-- Whispering Forest, Tirisfal (fix by SIN, from his Forever Bots 0.1.35 pack "Whispering Forest spawn fixes", apply.sql):
-- the 15 level 47-48 Rabid Longtooth (5288, guids 21200001-21200015) go from the Whispering Forest; the four level 8-9 Rabid
-- Forest Wolves stay. The Whispering Horror (260396) keeps one spawn, 46000006 in the underground crypt (still 5 min respawn).
-- His backup tables (forever_wf035_*) and exact removals are kept. Only what is needed to run here is changed:
--   * our DB updater runs files as plain statements, not through the mysql client, so his stored procedure (DELIMITER,
--     IF ... SIGNAL) is written out as idempotent statements. Rows that were already removed or modified locally are left alone.
--   * our 0.1.36 file 2026_11_12_36 already deleted the five hill Horrors 26039600-26039604 and put the four crypt Horrors
--     46000004-46000007 in pool 2603960 (one up at a time). His file stops on any pool membership, so that pool goes first, and
--     18 rows are removed (15 Longtooths + 46000004, 46000005, 46000007) instead of his 23.
--   * our level 8-9 rows for the Longtooths (creature_classic_level_spawn, 2026_11_12_21) go with them.
--   * a realm that already ran his own pack has his receipt and 23 backup rows; that is accepted as installed. A database with
--     none of the planned spawns or group memberships left is also treated as installed. Partial removals are completed from
--     whichever exact source rows remain.
CREATE TABLE IF NOT EXISTS forever_wf035_creature_before LIKE creature;
CREATE TABLE IF NOT EXISTS forever_wf035_group_before LIKE spawn_group;
CREATE TABLE IF NOT EXISTS forever_wf035_receipt (
    patch_id TINYINT UNSIGNED PRIMARY KEY,
    group_rows INT UNSIGNED NOT NULL
) ENGINE=InnoDB;

DROP TEMPORARY TABLE IF EXISTS wf035_plan;
CREATE TEMPORARY TABLE wf035_plan (
    guid BIGINT UNSIGNED PRIMARY KEY,
    entry INT UNSIGNED NOT NULL,
    x FLOAT NOT NULL, y FLOAT NOT NULL, z FLOAT NOT NULL
);
-- Source GUIDs and spawn positions distinguish the two imports from local custom spawns.
INSERT INTO wf035_plan VALUES
  (21200001,5288,1981.03,2186.19,137.617), (21200002,5288,1874.30,2200.44,142.587),
  (21200003,5288,1810.94,2105.00,136.203), (21200004,5288,1719.85,2103.36,146.472),
  (21200005,5288,1677.32,2172.19,145.918), (21200006,5288,1671.95,2087.19,149.061),
  (21200007,5288,1627.51,2045.02,147.176), (21200008,5288,1712.46,2252.43,146.924),
  (21200009,5288,1723.01,2326.22,140.271), (21200010,5288,1809.06,2359.44,133.602),
  (21200011,5288,1903.12,2271.83,142.053), (21200012,5288,1800.64,2350.31,132.990),
  (21200013,5288,1733.19,2313.16,141.879), (21200014,5288,1712.78,2266.16,147.217),
  (21200015,5288,1995.04,2192.08,134.658),
  (26039600,260396,2048.07,2644.72,179.735), (26039601,260396,2005.90,2626.65,204.555),
  (26039602,260396,1957.70,2626.65,193.620), (26039603,260396,2054.10,2599.53,171.318),
  (26039604,260396,2036.03,2599.53,154.690), (46000004,260396,2030.00,2653.76,108.200),
  (46000005,260396,2054.10,2599.53,108.591), (46000007,260396,1957.70,2626.65,109.858);

START TRANSACTION;
-- our 0.1.36 pool of the four crypt Horrors (2026_11_12_36)
DELETE FROM pool_members WHERE type = 0 AND poolSpawnId = 2603960 AND spawnId IN (46000004,46000005,46000006,46000007);
DELETE FROM pool_template WHERE entry = 2603960;

SET @wf035_installed = EXISTS (SELECT 1 FROM forever_wf035_receipt WHERE patch_id=1)
    OR (
        NOT EXISTS (SELECT 1 FROM creature c JOIN wf035_plan p ON p.guid=c.guid)
        AND NOT EXISTS (SELECT 1 FROM spawn_group g JOIN wf035_plan p ON p.guid=g.spawnId WHERE g.spawnType=0)
    );

INSERT IGNORE INTO forever_wf035_creature_before
SELECT c.* FROM creature c JOIN wf035_plan p ON p.guid=c.guid
WHERE c.map=0 AND c.id=p.entry AND ABS(c.position_x-p.x)<0.05
  AND ABS(c.position_y-p.y)<0.05 AND ABS(c.position_z-p.z)<0.05
  AND NOT @wf035_installed;
INSERT IGNORE INTO forever_wf035_group_before
SELECT g.* FROM spawn_group g JOIN forever_wf035_creature_before b ON b.guid=g.spawnId
WHERE g.spawnType=0 AND NOT @wf035_installed;
SET @wf035_group_rows = ROW_COUNT();
INSERT IGNORE INTO forever_wf035_receipt SELECT 1, @wf035_group_rows FROM DUAL WHERE NOT @wf035_installed;
DELETE g FROM spawn_group g JOIN forever_wf035_group_before b
  ON g.groupId=b.groupId AND g.spawnType=b.spawnType AND g.spawnId=b.spawnId WHERE NOT @wf035_installed;
DELETE c FROM creature c JOIN forever_wf035_creature_before b ON b.guid=c.guid
  AND b.map=c.map AND b.id=c.id AND b.position_x=c.position_x AND b.position_y=c.position_y AND b.position_z=c.position_z
WHERE NOT @wf035_installed;
-- our 2026_11_12_21 gave these Longtooths level 8-9; that row would point at a missing spawn and log an error at startup
DELETE l FROM creature_classic_level_spawn l JOIN wf035_plan p ON p.guid=l.guid
WHERE NOT EXISTS (SELECT 1 FROM creature c WHERE c.guid=l.guid);
COMMIT;
DROP TEMPORARY TABLE wf035_plan;
