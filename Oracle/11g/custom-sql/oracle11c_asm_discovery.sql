-- ASM disk group discovery.
SELECT
    NAME AS "{#DGNAME}"
FROM
    V$ASM_DISKGROUP
ORDER BY
    NAME
