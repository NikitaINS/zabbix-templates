-- Per-tablespace statistics.  :1 is the tablespace name from LLD.
-- Permanent and temporary tablespaces are handled in one result row.
-- The bind placeholder is defined once in the CTE: Oracle drivers count
-- each placeholder occurrence as a separate argument.
WITH ts AS (
    SELECT :1 AS tablespace_name FROM DUAL
)
SELECT
    TABLESPACE_NAME AS "tablespace",
    CONTENTS AS "contents",
    CASE STATUS
        WHEN 'ONLINE' THEN 1
        WHEN 'OFFLINE' THEN 2
        WHEN 'READ ONLY' THEN 3
        ELSE 0
    END AS "status",
    FILE_BYTES AS "file_bytes",
    MAX_BYTES AS "max_bytes",
    FREE_BYTES AS "free_bytes",
    USED_BYTES AS "used_bytes",
    CASE WHEN MAX_BYTES = 0 THEN 0 ELSE ROUND(FILE_BYTES * 100 / MAX_BYTES, 2) END AS "used_pct_max",
    CASE WHEN FILE_BYTES = 0 THEN 0 ELSE ROUND(USED_BYTES * 100 / FILE_BYTES, 2) END AS "used_file_pct",
    CASE WHEN MAX_BYTES = 0 THEN 0 ELSE ROUND(USED_BYTES * 100 / MAX_BYTES, 2) END AS "used_from_max_pct"
FROM (
    SELECT
        t.TABLESPACE_NAME,
        t.CONTENTS,
        t.STATUS,
        NVL(SUM(df.BYTES), 0) AS FILE_BYTES,
        NVL(SUM(GREATEST(df.BYTES, NVL(df.MAXBYTES, 0))), 0) AS MAX_BYTES,
        NVL(MAX(fs.FREE_BYTES), 0) AS FREE_BYTES,
        NVL(SUM(df.BYTES), 0) - NVL(MAX(fs.FREE_BYTES), 0) AS USED_BYTES
    FROM
        DBA_TABLESPACES t
        JOIN ts
            ON ts.tablespace_name = t.TABLESPACE_NAME
        LEFT JOIN DBA_DATA_FILES df
            ON df.TABLESPACE_NAME = t.TABLESPACE_NAME
        LEFT JOIN (
            SELECT TABLESPACE_NAME, SUM(BYTES) AS FREE_BYTES
            FROM DBA_FREE_SPACE
            GROUP BY TABLESPACE_NAME
        ) fs
            ON fs.TABLESPACE_NAME = t.TABLESPACE_NAME
    WHERE
        t.CONTENTS <> 'TEMPORARY'
    GROUP BY
        t.TABLESPACE_NAME,
        t.CONTENTS,
        t.STATUS

    UNION ALL

    SELECT
        t.TABLESPACE_NAME,
        t.CONTENTS,
        t.STATUS,
        NVL(SUM(tf.BYTES), 0) AS FILE_BYTES,
        NVL(SUM(GREATEST(tf.BYTES, NVL(tf.MAXBYTES, 0))), 0) AS MAX_BYTES,
        NVL(SUM(tf.BYTES), 0) - NVL(SUM(tsh.BYTES_USED), 0) AS FREE_BYTES,
        NVL(SUM(tsh.BYTES_USED), 0) AS USED_BYTES
    FROM
        DBA_TABLESPACES t
        JOIN ts
            ON ts.tablespace_name = t.TABLESPACE_NAME
        LEFT JOIN DBA_TEMP_FILES tf
            ON tf.TABLESPACE_NAME = t.TABLESPACE_NAME
        LEFT JOIN V$TEMP_SPACE_HEADER tsh
            ON tsh.TABLESPACE_NAME = t.TABLESPACE_NAME
            AND tsh.FILE_ID = tf.FILE_ID
    WHERE
        t.CONTENTS = 'TEMPORARY'
    GROUP BY
        t.TABLESPACE_NAME,
        t.CONTENTS,
        t.STATUS
)
