-- Main SGA pools in bytes.  Shared pool intentionally excludes its
-- subcomponents to avoid double counting (same approach as the official plugin).
SELECT
    NVL(SUM(CASE WHEN POOL = 'java pool' THEN BYTES END), 0) AS "java_pool",
    NVL(SUM(CASE WHEN POOL = 'large pool' THEN BYTES END), 0) AS "large_pool",
    NVL(SUM(CASE WHEN POOL = 'shared pool'
                   AND NAME NOT IN ('library cache', 'dictionary cache', 'free memory', 'sql area')
                 THEN BYTES END), 0) AS "shared_pool",
    NVL(SUM(CASE WHEN POOL IS NULL AND NAME = 'log_buffer' THEN BYTES END), 0) AS "log_buffer",
    NVL(SUM(CASE WHEN POOL IS NULL AND NAME = 'fixed_sga' THEN BYTES END), 0) AS "fixed_sga",
    NVL(SUM(CASE WHEN POOL IS NULL AND NAME IN ('buffer_cache', 'db_block_buffers') THEN BYTES END), 0) AS "buffer_cache"
FROM
    V$SGASTAT
