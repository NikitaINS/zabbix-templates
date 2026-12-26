[English](README.md) · [Скачать v0.2.0](https://github.com/NikitaINS/zabbix-templates/releases/tag/v0.2.0)

# Шаблоны мониторинга для Zabbix 7.0

Экспорты для Zabbix 7.0. Откройте папку модели, выберите протокол и следуйте инструкции рядом с шаблоном.

- HPE StoreOnce [2620](HP/StoreOnce/2620/), [3540](HP/StoreOnce/3540/), [4420](HP/StoreOnce/4420/) и [общий SNMP](HP/StoreOnce/Common/)
- [Oracle 11g и 20 SQL-запросов](Oracle/11g/)

## Опыт эксплуатации

По данным автора, шаблоны StoreOnce 3540 работают на ПО 3.15.x. На 2620 с ПО 3.1 наблюдались проблемы HTTP. Связь с версией ПО не установлена. [HPE исключает 2620 и 4420 из поддержки 3.15.0 и 3.15.1](https://support.hpe.com/hpesc/public/docDisplay?docId=c05300603de_de&docLocale=de_DE) и указывает для них ветку 3.13.x. HTTP экспериментальный. Сверьте каждый URI и поля XML с установленной версией. [Руководство HPE, стр. 8](https://support.hpe.com/hpesc/public/api/document/c05273975#page=8) связывает REST API 3.0 с ПО 3.15.x и описывает ответы XML.

Common — общий SNMP-шаблон на SEMI-MIB. Его ключи и OID совпадают с модельными вариантами 2620 и 3540. Выбирайте один SNMP-шаблон на узел.

Исходный шаблон Oracle 11g применяется в эксплуатации. У этой редакции собственные значения четырёх дополнительных порогов. Перед импортом сравните их с действующими настройками.

## Состав и проверка

Статически проверены ключи и ссылки на мастер-элементы внутри файлов. Столбец «Мастера» учитывает уникальные ссылки. Импорт на сервер, сбор значений и срабатывание триггеров требуют испытаний на стенде. Перед обновлением существующих шаблонов сделайте экспорт и проверьте совпадения UUID и ключей.

| Файл | Элементы | LLD | Прототипы элементов | Триггеры | Прототипы триггеров | Мастера | Нет мастера |
|---|---:|---:|---:|---:|---:|---:|---:|
| HP/StoreOnce/2620/storeonce-2620-ssh.yaml | 41 | 8 | 17 | 7 | 5 | 2 | 0 |
| HP/StoreOnce/2620/storeonce-2620-ssh-cli.yaml | 20 | 3 | 20 | 7 | 12 | 8 | 0 |
| HP/StoreOnce/3540/storeonce-3540-http.yaml | 19 | 4 | 12 | 7 | 2 | 4 | 0 |
| HP/StoreOnce/3540/storeonce-3540-ipmi.yaml | 6 | 3 | 5 | 4 | 3 | 1 | 0 |
| HP/StoreOnce/Common/storeonce-semi-mib.yaml | 3 | 2 | 17 | 2 | 4 | 0 | 0 |
| HP/StoreOnce/4420/storeonce-4420-http.yaml | 14 | 4 | 16 | 6 | 17 | 4 | 0 |
| HP/StoreOnce/4420/storeonce-4420-ssh.yaml | 54 | 9 | 18 | 14 | 6 | 14 | 0 |
| HP/StoreOnce/2620/storeonce-2620-http.json | 13 | 4 | 16 | 6 | 17 | 4 | 0 |
| Oracle/11g/oracle-11g.json | 72 | 4 | 22 | 19 | 15 | 11 | 0 |

<a id="walkthrough"></a>

## Как проверить число процессов Oracle

1. Откройте [запрос](Oracle/11g/custom-sql/oracle11c_processes.sql). Он считает строки V$PROCESS и возвращает поле proc_num.
2. В тесте предобработки зависимого элемента укажите синтетический ответ мастера `[{"proc_num":42}]`. Выражение `$[0]['proc_num']` должно вернуть **42**.
3. При пустом массиве проверьте ответ мастера и доступ к представлению. Если поле называется PROC_NUM, проверьте кавычки в псевдониме SQL. Пустой ответ нельзя считать нулём.

Для локальной проверки выполните `python -m pip install PyYAML`, `python tests/templates.py` и `python Oracle/11g/validate.py` из корня репозитория.

[Portfolio](https://nikitains.github.io/#opensource) · [GitHub Actions](https://github.com/NikitaINS/zabbix-templates/actions)
