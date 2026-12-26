# Oracle 11g · Zabbix 7.0

1. Configure Agent 2 active checks and its Oracle plugin with a compatible Oracle client. Copy only the 20 files in custom-sql into the directory configured in Plugins.Oracle.CustomQueriesPath. Enable custom queries and restart the agent.
2. Run preflight.sql as the monitoring account in SQL*Plus. It checks access to 21 views without reading rows. Review any ORA errors, especially ASM access.
3. Import oracle-11g.json on staging. Set {$ORACLE.CONNSTRING}, {$ORACLE.SERVICE}, {$ORACLE.USER} and {$ORACLE.PASSWORD} on the host. Listener connectivity is checked from the server or proxy. All custom queries including FRA run as active checks.
4. Check version, FRA, sessions and discovery results. The WARN/HIGH defaults of 90/95 for USED.PCT.FROM.MAX and UTIL.PCT.MAX are examples. Allocated bytes may equal maximum bytes even when space is free. Compare inherited macros and tune thresholds before enabling notifications.
5. Preserve the original template and SQL directory for rollback. Review name and group changes before updating a matching UUID.
