-- Current instance information (Oracle 11.2.0.4).
-- V$INSTANCE.VERSION is used because VERSION_FULL does not exist in 11g.
SELECT
    INSTANCE_NAME AS "instance",
    HOST_NAME AS "hostname",
    VERSION AS "version",
    FLOOR((SYSDATE - STARTUP_TIME) * 60 * 60 * 24) AS "uptime",
    CASE STATUS
        WHEN 'STARTED' THEN 1
        WHEN 'MOUNTED' THEN 2
        WHEN 'OPEN' THEN 3
        WHEN 'OPEN MIGRATE' THEN 4
        ELSE 0
    END AS "status",
    CASE ARCHIVER
        WHEN 'STOPPED' THEN 1
        WHEN 'STARTED' THEN 2
        WHEN 'FAILED' THEN 3
        ELSE 0
    END AS "archiver",
    CASE INSTANCE_ROLE
        WHEN 'PRIMARY_INSTANCE' THEN 1
        WHEN 'SECONDARY_INSTANCE' THEN 2
        ELSE 0
    END AS "role"
FROM
    V$INSTANCE
