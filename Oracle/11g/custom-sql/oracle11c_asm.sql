-- Per-disk-group ASM statistics.  :1 is {#DGNAME} from LLD.
SELECT
    NAME AS "name",
    TYPE AS "type",
    TOTAL_MB AS "total_mb",
    USABLE_FILE_MB AS "usable_file_mb",
    ROUND(TOTAL_MB / CASE TYPE WHEN 'NORMAL' THEN 2 WHEN 'HIGH' THEN 3 ELSE 1 END * 1024 * 1024) AS "total_bytes",
    ROUND(USABLE_FILE_MB * 1024 * 1024) AS "free_bytes",
    CASE
        WHEN TOTAL_MB = 0 THEN 0
        ELSE ROUND((100 - (USABLE_FILE_MB / (TOTAL_MB / CASE TYPE WHEN 'NORMAL' THEN 2 WHEN 'HIGH' THEN 3 ELSE 1 END)) * 100) * 100) / 100
    END AS "used_pct"
FROM
    V$ASM_DISKGROUP_STAT
WHERE
    NAME = :1
