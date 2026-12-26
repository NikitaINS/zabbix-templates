-- Session counters and lock statistics.
-- :1 is {$ORACLE.SESSION.LOCK.MAX.TIME} (seconds).
SELECT
    s.active_user,
    s.inactive_user,
    s.active_background,
    s.inactive_background,
    s.total,
    l.long_time_locked,
    ROUND(l.lock_count * 100 / GREATEST(s.total, 1), 2) AS lock_rate
FROM (
    SELECT
        COUNT(CASE WHEN STATUS = 'ACTIVE'   AND TYPE = 'USER'       THEN 1 END) AS active_user,
        COUNT(CASE WHEN STATUS = 'INACTIVE' AND TYPE = 'USER'       THEN 1 END) AS inactive_user,
        COUNT(CASE WHEN STATUS = 'ACTIVE'   AND TYPE = 'BACKGROUND' THEN 1 END) AS active_background,
        COUNT(CASE WHEN STATUS = 'INACTIVE' AND TYPE = 'BACKGROUND' THEN 1 END) AS inactive_background,
        COUNT(*) AS total
    FROM V$SESSION
) s
CROSS JOIN (
    SELECT
        COUNT(*) AS lock_count,
        COUNT(CASE WHEN BLOCKING_SESSION_STATUS = 'VALID'
                    AND SECONDS_IN_WAIT > :1
              THEN 1 END) AS long_time_locked
    FROM V$SESSION
    WHERE BLOCKING_SESSION IS NOT NULL
) l;