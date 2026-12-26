[Русский](README.ru.md) · [Download v0.1.0](https://github.com/NikitaINS/zabbix-templates/releases/tag/v0.1.0) · [MIT](LICENSE)

# Zabbix templates

Monitor HPE StoreOnce and Oracle 11g with Zabbix 7.0.

## Choose a collector

| Target | Collection | Deployment notes |
|---|---|---|
| [StoreOnce SEMI-MIB](HP/StoreOnce/Common/) | Shared SNMP template | One per host. Inventory defaults to 12h. Set `{$SEMI.INVENTORY.INTERVAL}` to 1h for the former 3540 profile. |
| [2620](HP/StoreOnce/2620/) | iLO SSH, StoreOnce CLI, experimental HTTP | Use the iLO address for hardware and the appliance management address for CLI. |
| [3540](HP/StoreOnce/3540/) | HTTP, IPMI, shared SNMP | Original templates used by the author on 3.15.x. Check API version and sensor discovery. |
| [4420](HP/StoreOnce/4420/) | iLO SSH, experimental HTTP | Match XML fields against the installed firmware. |
| [Oracle 11g](Oracle/11g/) | Agent 2 and 20 custom queries | Active checks, one host per instance. See the [query guide](Oracle/11g/README.en.md). |

[HPE's firmware notice](https://support.hpe.com/hpesc/public/docDisplay?docId=c05300603de_de&docLocale=de_DE) excludes the 2620 and 4420 from 3.15.0 and 3.15.1. [REST API support](https://support.hpe.com/hpesc/public/api/document/c05273975#page=8) alone does not establish firmware compatibility.

## Before import

Back up the existing export. Pick a single template file, review UUID and group changes in a staging Zabbix 7.0 instance, and configure the host interface and connection macros. Keep credentials on the host. Check TLS settings for HTTP. Compare master values, discovery counts and trigger recovery with the device console. Avoid attaching overlapping SNMP variants.

## Validation

Run `python Oracle/11g/validate.py` offline. It checks SQL names, binds, column references and thresholds. This release has not been verified end to end on the target infrastructure. Detailed per-model notes are in Russian.
