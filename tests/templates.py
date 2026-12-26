"""Validate local references in each Zabbix export without contacting hosts."""
import json
from pathlib import Path
import re

import yaml

root = Path(__file__).resolve().parents[1]


def objects(value):
    if isinstance(value, dict):
        yield value
        for child in value.values():
            yield from objects(child)
    elif isinstance(value, list):
        for child in value:
            yield from objects(child)


files = sorted(root.glob('HP/StoreOnce/*/storeonce-*.*')) + [root/'Oracle/11g/oracle-11g.json']
files = [p for p in files if p.suffix in ('.json', '.yaml')]
assert len(files) == 9, files
for path in files:
    text = path.read_text(encoding='utf-8-sig')
    data = (json.loads if path.suffix == '.json' else yaml.safe_load)(text)
    export = data['zabbix_export']
    assert export['version'] == '7.0', path
    assert export['templates'], path
    for template in export['templates']:
        nodes = list(objects(template))
        keys = [item['key'] for obj in nodes
                for group in ('items', 'discovery_rules', 'item_prototypes')
                for item in obj.get(group, []) if 'key' in item]
        assert keys and len(set(keys)) == len(keys), path
        masters = {obj['master_item']['key'] for obj in nodes if 'master_item' in obj}
        assert not masters.difference(keys), (path, masters.difference(keys))
        ids = [obj['uuid'] for obj in nodes if 'uuid' in obj]
        assert len(ids) == len(set(ids)), path
        assert all(re.fullmatch('[0-9a-f]{32}', uid) for uid in ids), path
        used = set(re.findall(r'\{\$[A-Z0-9_.]+\}', json.dumps(template)))
        declared = {m['macro'] for m in template.get('macros', [])}
        assert not used - declared, (path, used - declared)
        print(path.name, len(keys), 'keys,', len(masters), 'masters')

