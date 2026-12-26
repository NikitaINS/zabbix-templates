-- Redo log groups available for a switch.
SELECT COUNT(*) AS "available" FROM V$LOG WHERE STATUS IN ('INACTIVE', 'UNUSED')
