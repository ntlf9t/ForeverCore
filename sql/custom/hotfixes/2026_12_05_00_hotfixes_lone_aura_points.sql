SET NAMES utf8mb4;
START TRANSACTION;

-- SPELL_ATTR8_AURA_POINTS_ON_CLIENT is Attributes[8], i.e. SQL Attributes9.
UPDATE hotfixes.spell_misc
SET Attributes8 = Attributes8 & ~4096, Attributes9 = Attributes9 | 4096
WHERE ID = 931001 AND SpellID = 931001 AND VerifiedBuild = 70938
  AND ((Attributes8 & 4096) <> 0 OR (Attributes9 & 4096) = 0);
SET @misc_changed = ROW_COUNT();

UPDATE hotfixes.hotfix_blob
SET `Blob` = REPLACE(REPLACE(`Blob`, '$s', '$w'), '减伤', '承伤')
WHERE TableHash = 3776013982 AND RecordId = 931001 AND VerifiedBuild = 70938
  AND locale IN ('enUS', 'zhCN') AND INSTR(`Blob`, '$s1') > 0;
SET @text_changed = ROW_COUNT();

-- Publish new identifiers so clients also refresh cached records.
SET @hid = (SELECT MAX(Id) FROM hotfixes.hotfix_data);
UPDATE hotfixes.hotfix_data SET Id = @hid + 1, UniqueId = @hid + 1
WHERE TableHash = 3322146344 AND RecordId = 931001 AND VerifiedBuild = 70938 AND @misc_changed > 0;
UPDATE hotfixes.hotfix_data SET Id = @hid + 2, UniqueId = @hid + 2
WHERE TableHash = 3776013982 AND RecordId = 931001 AND VerifiedBuild = 70938 AND @text_changed > 0;

COMMIT;
