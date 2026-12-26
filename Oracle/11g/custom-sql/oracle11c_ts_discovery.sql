-- Tablespace discovery.  Oracle 11g is non-CDB, so NOCDB is synthesized.
SELECT
    TABLESPACE_NAME AS "{#TABLESPACE}",
    CONTENTS AS "{#CONTENTS}",
    'NOCDB' AS "{#CON_NAME}",
    0 AS "{#CON_ID}"
FROM
    DBA_TABLESPACES
ORDER BY
    TABLESPACE_NAME
