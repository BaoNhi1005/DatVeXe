USE notification_db;

UPDATE notifications
SET
    subject = REPLACE(subject, 'EcoBus', 'GreenC'),
    content = REPLACE(content, 'EcoBus', 'GreenC')
WHERE subject LIKE '%EcoBus%'
   OR content LIKE '%EcoBus%';