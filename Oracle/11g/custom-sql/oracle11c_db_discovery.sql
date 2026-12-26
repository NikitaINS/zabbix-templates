-- Database discovery.  Oracle 11g is non-CDB.
SELECT
    NAME AS "{#DBNAME}",
    'No-CDB' AS "{#TYPE}"
FROM
    V$DATABASE
