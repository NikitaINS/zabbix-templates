-- Fast Recovery Area statistics.  An empty V$RECOVERY_FILE_DEST is
-- normal when FRA is not configured; NVL keeps the row usable.
SELECT
    ag.space_limit,
    ag.space_used,
    ag.space_reclaimable,
    ag.number_of_files,
    ag.usable_pct,
    rc.restore_point
FROM (
    SELECT
        NVL(MAX(SPACE_LIMIT), 0)            AS space_limit,
        NVL(MAX(SPACE_USED), 0)             AS space_used,
        NVL(MAX(SPACE_RECLAIMABLE), 0)      AS space_reclaimable,
        NVL(MAX(NUMBER_OF_FILES), 0)        AS number_of_files,
        CASE
            WHEN NVL(MAX(SPACE_LIMIT), 0) = 0 THEN 0
            ELSE ROUND(
                (100 - (100 * (NVL(MAX(SPACE_USED), 0) - NVL(MAX(SPACE_RECLAIMABLE), 0)) / MAX(SPACE_LIMIT))) 
                * 100
            ) / 100
        END AS usable_pct
    FROM V$RECOVERY_FILE_DEST
) ag
CROSS JOIN (
    SELECT COUNT(*) AS restore_point
    FROM V$RESTORE_POINT
) rc;