-- Days before the monitoring user's password expires.
-- USER is the database user used by the Oracle plugin session.
SELECT
    NVL(ROUND(DECODE(SIGN(NVL(EXPIRY_DATE, SYSDATE + 999) - SYSDATE),
                     -1, 0,
                     NVL(EXPIRY_DATE, SYSDATE + 999) - SYSDATE)), 0) AS "exp_passwd_days_before"
FROM
    DBA_USERS
WHERE
    USERNAME = USER
