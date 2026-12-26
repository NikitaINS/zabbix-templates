-- Oracle 11.2.0.4 system metrics (60-second group).
-- Returns one row; column aliases are used as JSON keys by the template.
SELECT
    MAX(CASE WHEN METRIC_NAME = 'Active Parallel Sessions' THEN ROUND(VALUE, 3) END) AS "Active Parallel Sessions",
    MAX(CASE WHEN METRIC_NAME = 'Active Serial Sessions' THEN ROUND(VALUE, 3) END) AS "Active Serial Sessions",
    MAX(CASE WHEN METRIC_NAME = 'Average Active Sessions' THEN ROUND(VALUE, 3) END) AS "Average Active Sessions",
    MAX(CASE WHEN METRIC_NAME = 'Buffer Cache Hit Ratio' THEN ROUND(VALUE, 3) END) AS "Buffer Cache Hit Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Cursor Cache Hit Ratio' THEN ROUND(VALUE, 3) END) AS "Cursor Cache Hit Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Database CPU Time Ratio' THEN ROUND(VALUE, 3) END) AS "Database CPU Time Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Database Wait Time Ratio' THEN ROUND(VALUE, 3) END) AS "Database Wait Time Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Disk Sort Per Sec' THEN ROUND(VALUE, 3) END) AS "Disk Sort Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Enqueue Timeouts Per Sec' THEN ROUND(VALUE, 3) END) AS "Enqueue Timeouts Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'GC CR Block Received Per Second' THEN ROUND(VALUE, 3) END) AS "GC CR Block Received Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Global Cache Blocks Corrupted' THEN ROUND(VALUE, 3) END) AS "Global Cache Blocks Corrupted",
    MAX(CASE WHEN METRIC_NAME = 'Global Cache Blocks Lost' THEN ROUND(VALUE, 3) END) AS "Global Cache Blocks Lost",
    MAX(CASE WHEN METRIC_NAME = 'Library Cache Hit Ratio' THEN ROUND(VALUE, 3) END) AS "Library Cache Hit Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Logons Per Sec' THEN ROUND(VALUE, 3) END) AS "Logons Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Long Table Scans Per Sec' THEN ROUND(VALUE, 3) END) AS "Long Table Scans Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Memory Sorts Ratio' THEN ROUND(VALUE, 3) END) AS "Memory Sorts Ratio",
    MAX(CASE WHEN METRIC_NAME = 'Physical Read Bytes Per Sec' THEN ROUND(VALUE, 3) END) AS "Physical Read Bytes Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Physical Reads Per Sec' THEN ROUND(VALUE, 3) END) AS "Physical Reads Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Physical Write Bytes Per Sec' THEN ROUND(VALUE, 3) END) AS "Physical Write Bytes Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Physical Writes Per Sec' THEN ROUND(VALUE, 3) END) AS "Physical Writes Per Sec",
    MAX(CASE WHEN METRIC_NAME = 'Rows Per Sort' THEN ROUND(VALUE, 3) END) AS "Rows Per Sort",
    MAX(CASE WHEN METRIC_NAME = 'Shared Pool Free %' THEN ROUND(VALUE, 3) END) AS "Shared Pool Free %",
    MAX(CASE WHEN METRIC_NAME = 'SQL Service Response Time' THEN ROUND(VALUE, 3) END) AS "SQL Service Response Time",
    MAX(CASE WHEN METRIC_NAME = 'Temp Space Used' THEN ROUND(VALUE, 3) END) AS "Temp Space Used",
    MAX(CASE WHEN METRIC_NAME = 'Total Sorts Per User Call' THEN ROUND(VALUE, 3) END) AS "Total Sorts Per User Call",
    MAX(CASE WHEN METRIC_NAME = 'User Rollbacks Per Sec' THEN ROUND(VALUE, 3) END) AS "User Rollbacks Per Sec"
FROM
    V$SYSMETRIC
WHERE
    GROUP_ID = 2
