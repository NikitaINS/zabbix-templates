"""Offline checks for the supplied Oracle 11g export. Python 3.9+, standard library."""
import json
import re
from pathlib import Path

base = Path(__file__).resolve().parent
export = json.loads((base / "oracle-11g.json").read_text("utf-8"))["zabbix_export"]
template = export["templates"][0]
queries = {p.stem: re.sub(r"--[^\n]*", "", p.read_text("utf-8"))
           for p in (base / "custom-sql").glob("*.sql")}
rules = template["discovery_rules"]
items = template["items"] + rules + [i for r in rules for i in r["item_prototypes"]]
keys = {i["key"] for i in items}
macros = {x["macro"]: x.get("value", "") for x in template["macros"]}
errors = []
used = set()
paths = 0
if len(keys) != len(items):
    errors.append("Duplicate key")
for name in set(re.findall(r"\{\$[\w.]+\}", json.dumps(export))) - macros.keys():
    errors.append("Missing macro " + name)
for metric in ("USED.PCT.MAX", "USED.PCT.FROM.MAX", "UTIL.PCT.MAX"):
    prefix = "{$ORACLE.TBS." + metric
    if not 0 <= float(macros[prefix + ".WARN}"]) < float(macros[prefix + ".HIGH}"]) <= 100:
        errors.append("Threshold order " + metric)
for item in items:
    master = item.get("master_item", {}).get("key")
    if master and master not in keys:
        errors.append("Missing master " + master)
    key = master or item["key"]
    if not key.startswith("oracle.custom.query["):
        continue
    if not master and item.get("type") != "ZABBIX_ACTIVE":
        errors.append("Expected active agent for " + key)
    args = re.findall(r'"([^"]*)"', key)
    query = args[4]
    used.add(query)
    if query not in queries:
        errors.append("Missing SQL " + query)
        continue
    sql = queries[query]
    if len(re.findall(r":\d+", sql)) != len(args) - 5:
        errors.append("Bind count " + query)
    for step in item.get("preprocessing", []):
        if step["type"] != "JSONPATH":
            continue
        field = re.fullmatch(r"\$\[0\]\['([^']+)'\]", step["parameters"][0])
        if not field:
            errors.append("Review JSONPath " + step["parameters"][0])
            continue
        paths += 1
        column = field[1]
        if '"'+column+'"' not in sql and not (column.isupper() and re.search(r"\b"+re.escape(column)+r"\b", sql, re.I)):
            errors.append(query + " missing column " + column)
if len(used) != 20 or used != set(queries):
    errors.append("SQL inventory differs from expected 20 queries")
for query, sql in queries.items():
    for alias in re.findall(r'\bAS\s+"([^"]+)"', sql, re.I):
        if len(alias.encode()) > 30:
            errors.append("Long identifier " + query + " " + alias)
print(f"{len(keys)} keys, {len(used)} queries, {paths} JSON paths")
if errors:
    raise SystemExit("\n".join(errors))
print("Static checks passed. No connection to Oracle or Zabbix.")
