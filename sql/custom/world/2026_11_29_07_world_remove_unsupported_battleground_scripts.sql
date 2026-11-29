-- Keep battleground script registrations only for maps available to this client.
-- These retail-era maps have no Map.db2 battleground/arena entry in Forever and
-- are rejected by BattlegroundMgr during startup.
DELETE FROM `battleground_scripts`
WHERE `MapId` IN (
    566, 572, 607, 617, 618, 628, 726, 727, 761, 980, 998, 1134, 1504, 1505,
    1552, 1672, 1803, 1825, 1911, 2106, 2107, 2167, 2373, 2509, 2547, 2563,
    2656, 2759
);
