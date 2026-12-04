-- Match the existing zhCN creature name Abigail Sawyer (阿比盖恩·萨叶尔).
START TRANSACTION;

UPDATE `quest_template_locale` SET `LogTitle`='萨叶尔的遗产'
WHERE `ID`=97001 AND `locale`='zhCN' AND `LogTitle`='索耶的遗产';
UPDATE `quest_template_locale` SET `LogDescription`=REPLACE(`LogDescription`,'索耶家族','萨叶尔家族')
WHERE `ID` IN (97001,97006,97007) AND `locale`='zhCN' AND `LogDescription` LIKE '%索耶家族%';

COMMIT;
