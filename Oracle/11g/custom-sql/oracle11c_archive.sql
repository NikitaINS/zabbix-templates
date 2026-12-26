-- Per-destination archive log statistics.  :1 is {#DEST_NAME} from LLD.
SELECT
    d.DEST_NAME AS "dest_name",
    CASE d.STATUS
        WHEN 'VALID' THEN 3
        WHEN 'DEFERRED' THEN 2
        WHEN 'ERROR' THEN 1
        ELSE 0
    END AS "status",
    NVL(d.LOG_SEQUENCE, 0) AS "log_sequence",
    NVL(TO_CHAR(d.ERROR), ' ') AS "error"
FROM
    V$ARCHIVE_DEST d,
    V$DATABASE db
WHERE
    d.STATUS != 'INACTIVE'
    AND db.LOG_MODE = 'ARCHIVELOG'
    AND d.DEST_NAME = :1
