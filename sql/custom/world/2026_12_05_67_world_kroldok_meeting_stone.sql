-- Krol'dok's cached meeting stone (type 23, area 16842). The outdoor spot
-- is inferred from the cave floor on map 0, outside the transfer trigger.
INSERT INTO `gameobject`
    (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`position_x`,`position_y`,`position_z`,
     `orientation`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`VerifiedBuild`)
SELECT 922110004,700626,0,16591,17780,'0',-7682,-3706,157.634,0,1,120,255,1,-1
WHERE NOT EXISTS (
    SELECT 1 FROM `gameobject` g JOIN `gameobject_template` t ON t.`entry`=g.`id`
    WHERE g.`map`=0 AND t.`type`=23 AND t.`Data2`=16842
      AND ABS(g.`position_x`+7682)<30 AND ABS(g.`position_y`+3706)<30 AND ABS(g.`position_z`-157.634)<5
);

INSERT INTO `gameobject_template_locale` (`entry`,`locale`,`name`,`VerifiedBuild`)
VALUES (700626,'zhCN','集合石',0)
ON DUPLICATE KEY UPDATE `name`=IF(COALESCE(`name`,'')='',VALUES(`name`),`name`);
