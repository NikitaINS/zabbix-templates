-- Selected instance parameters (values are numeric strings).
SELECT
    MAX(CASE WHEN NAME = 'sessions' THEN TO_NUMBER(VALUE) END) AS "sessions",
    MAX(CASE WHEN NAME = 'processes' THEN TO_NUMBER(VALUE) END) AS "processes",
    MAX(CASE WHEN NAME = 'db_files' THEN TO_NUMBER(VALUE) END) AS "db_files"
FROM
    V$SYSTEM_PARAMETER
WHERE
    NAME IN ('sessions', 'processes', 'db_files')
