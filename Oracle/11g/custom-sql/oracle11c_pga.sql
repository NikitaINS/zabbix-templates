-- PGA statistics (one row with the metrics used by the template).
SELECT
    MAX(CASE WHEN NAME = 'aggregate PGA target parameter' THEN VALUE END) AS "aggregate PGA target parameter",
    MAX(CASE WHEN NAME = 'global memory bound' THEN VALUE END) AS "global memory bound",
    MAX(CASE WHEN NAME = 'total PGA allocated' THEN VALUE END) AS "total PGA allocated",
    MAX(CASE WHEN NAME = 'total PGA inuse' THEN VALUE END) AS "total PGA inuse",
    MAX(CASE WHEN NAME = 'total freeable PGA memory' THEN VALUE END) AS "total freeable PGA memory"
FROM
    V$PGASTAT
