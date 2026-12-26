-- Archive destinations discovery (only in ARCHIVELOG mode).
SELECT DISTINCT
    d.DEST_NAME AS "{#DEST_NAME}"
FROM
    V$ARCHIVE_DEST d,
    V$DATABASE db
WHERE
    d.STATUS != 'INACTIVE'
    AND db.LOG_MODE = 'ARCHIVELOG'
ORDER BY
    d.DEST_NAME
