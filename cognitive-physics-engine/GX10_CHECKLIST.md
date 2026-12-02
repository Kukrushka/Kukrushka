# Чек-лист подготовки GX10 (под наблюдением человека)

**Ни один шаг ещё не выполнен.** Всё ниже — UNKNOWN, пока шаг не пройден на самой GX10 и его результат не записан в журнал с `where = gx10` и `evidence_level = CONFIRMED_ON_GX10`. Облачные проверки (`SYSTEM_PLAN.md`, раздел 10) этот чек-лист не заменяют.

Правила:
- каждый шаг выполняет или подтверждает человек;
- при любом условии остановки дальше не идём, записываем событие `FAILED` или `BLOCKED` и разбираемся;
- шаги, помеченные **[разрешение]**, требуют отдельного «да» человека непосредственно перед ними;
- `confirm`, `loop` и `once` в этом чек-листе **не запускаются**, а `guard.py` этой версии их блокирует.

Пути ниже — предложение: проект `/srv/cpe/repo`, запуск исполнителей `/srv/cpe/exec`, носитель для копии `/media/BACKUP`.

## Шаг 1. Инвентаризация машины (только чтение)

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `uname -m; cat /etc/os-release` | `aarch64`; название и версия ОС записаны | не aarch64 |
| `python3 --version` | ≥ 3.11 (нужен `tomllib`) | меньше 3.11 |
| `nvidia-smi`; `free -g`; `df -h` | GPU виден, память и свободный диск записаны | места меньше, чем модель + 2× копия |
| `command -v git unshare setpriv prlimit nft visudo age sudo` | все найдены | чего-то нет: ставить только с **[разрешения]** |
| `unshare --map-current-user -n true && echo userns-ok` от обычного пользователя | `userns-ok` | ошибка. На Ubuntu 24.04 AppArmor может запрещать пространства имён без root (`sysctl kernel.apparmor_restrict_unprivileged_userns`). Тогда изоляция исполнителя по сети не работает: исполнители выключены до решения |
| `sudo nft list ruleset` | записан текущий набор правил | — |

Результат записывается событием `inventory` (`where = gx10`).

## Шаг 2. Пользователи, папки, права [разрешение]

| Действие | Проверка | Стоп, если |
|---|---|---|
| `sudo useradd -r -m -d /srv/cpe cpe`; `sudo useradd -r -M -s /usr/sbin/nologin cpe-exec`; оператор `cpe-op` — учётная запись человека или сессии Claude Code | `id cpe cpe-exec cpe-op` | — |
| `git clone` (или из копии) в `/srv/cpe/repo`, владелец `cpe:cpe`; `chmod 750` на код, `chmod 700` на `data/` и `system/`; группа `cpe-read` (только чтение кода) для `cpe-op` | `sudo -u cpe-op cat /srv/cpe/repo/cognitive-physics-engine/data/ledger.jsonl` → **Permission denied**; `sudo -u cpe-op touch /srv/cpe/repo/cognitive-physics-engine/engine/x` → **Permission denied** | любое из этих действий удалось |
| `/srv/cpe/exec`: `executor_runner.py` и `executor_tasks/` принадлежат root, режим 755. Модели и проект **не** доступны на чтение всем (`chmod o-rwx`) | `sudo -u cpe-exec cat /srv/cpe/repo/cognitive-physics-engine/FREEZE.json` → **Permission denied** | файл прочитан |
| Правило sudo: `visudo -cf system/gx10/sudoers.cpe`, затем `sudo install -m 440 system/gx10/sudoers.cpe /etc/sudoers.d/cpe` | `sudo -l -U cpe-op` показывает только `guard.py`; `sudo -u cpe-op sudo -u cpe /usr/bin/python3 /srv/cpe/repo/cognitive-physics-engine/engine/run.py smoke` → **отказ sudo** | sudo разрешил `run.py` |

## Шаг 3. Резервная копия и восстановление [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `age-keygen -o /media/KEY/cpe.key`. Ключ хранится **не** на GX10 и **не** в git | файл ключа на отдельном носителе | ключ оказался в репозитории |
| `sudo -u cpe python3 system/backup.py create --dest /media/BACKUP/cpe-<дата> --age-recipient <публичный ключ>` | без «possible secrets», `encrypted: true` | найден секрет: убрать его в переменные окружения и повторить |
| `python3 system/backup.py verify --backup /media/BACKUP/cpe-<дата> --restore-to /srv/cpe/restore-test --age-identity /media/KEY/cpe.key` | `"ok": true`, `problems: []`, `check_state OK`, тесты пройдены | любая проблема |
| записать событие: sha256 копии, HEAD, число файлов, `where = gx10`, `CONFIRMED_ON_GX10`; удалить `/srv/cpe/restore-test` **[разрешение]** | — | — |

## Шаг 4. Границы ОС на GX10

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `sudo python3 system/test_os_boundaries.py` | 8 тестов `ok`. Во враждебной задаче запрещены: чтение файла только для root, запись в защищённую папку, интернет, loopback, `kill`, `setuid`, 1 ГБ памяти, файл 2 МБ, 64 процесса. Разрешены (известные пределы): чтение файлов, доступных всем, запись в `/tmp`, запуск программ внутри тех же ограничений | любой пункт из списка «запрещено» разрешён |
| `sudo -u cpe-exec python3 -I /srv/cpe/exec/gx10/exec_access_audit.py --roots / --out /srv/cpe/exec-audit.json` | `sensitive_readable` пуст: ничего из проекта, `data/`, журналов, моделей, ключей, конфигураций; `writable_dirs` — только `/tmp`, `/var/tmp`, `/dev/shm` (известный предел) | исполнитель читает что-то из проекта, `data/`, `verify-layer/data`, моделей или ключей, или может писать куда-то ещё |
| от `cpe`: `sudo -u cpe-exec /usr/bin/python3 -I /srv/cpe/exec/executor_runner.py float_sum_error '{"n":1000,"seed":1}'` | `exit 0`, JSON с результатом | ошибка `unshare` (см. шаг 1) |

## Шаг 5. Файрвол без модели [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| вписать реальные uid (`id -u cpe` и др.) в `system/gx10/nft-cpe.conf`; `sudo nft -c -f system/gx10/nft-cpe.conf`; затем `sudo nft -f system/gx10/nft-cpe.conf` | синтаксис в порядке, таблица `inet cpe` есть | ошибка |
| `sudo ENGINE_USER=cpe MODEL_USER=ollama ops/check_firewall.sh` | проверки 1 и 3 (правило, исходящий TCP, DNS, HTTPS) пройдены; проверки 2 и 4 на этом шаге не пройдут: сервера модели ещё нет | любая проверка 3 не прошла. Если проверка 1 пишет `MISSING`, а `nft list ruleset` показывает uid числами, правило может быть в порядке: скрипт ищет имена, как это выводит nft — UNKNOWN, сверить вручную |
| `sudo -u cpe-exec python3 -c "import socket; socket.create_connection(('1.1.1.1',443),3)"` | ошибка | соединение открылось |

## Шаг 6. Одна модель [разрешение: какая именно, источник, размер]

| Действие | Ожидается | Стоп, если |
|---|---|---|
| человек выбирает одну модель и записывает событие `permission` | — | — |
| установить сервер (например, Ollama) и скачать модель. На время скачивания снять правило только для `OLLAMA_UID` и сразу вернуть его обратно | `ollama list` показывает модель | — |
| `sudo nft list table inet cpe` | правило снова на месте | правила нет |
| `python3 system/model_inventory.py --kind ollama --store <каталог моделей> --name <имя:тег>` | `missing: []`, `all_files_verified: true`, записаны источник, ревизия, квантование, sha256 весов и лицензии | любое поле в `missing` |
| человек читает текст лицензии (sha256 из описи) и записывает решение событием | лицензия разрешает задуманное использование | не разрешает или неясно |
| `check_firewall.sh` полностью; `sudo -u cpe-op curl -m3 http://127.0.0.1:11434/api/tags` | `ALL CHECKS PASSED`; у `cpe-op` соединение **отклонено** | `cpe-op` достучался до модели |

## Шаг 7. Тесты на GX10

| Команда (от `cpe`) | Ожидается | Стоп, если |
|---|---|---|
| `python3 tests/test_engine.py` | 25 тестов пройдены | любой не прошёл |
| `python3 system/test_system.py` | 18 тестов пройдены | любой не прошёл |
| `python3 system/check_state.py` | `OK` | не `OK` |

## Шаг 8. `smoke` [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `cp config.example.toml config.toml`, вписать имя модели; правила `[rules]` не трогать | `snapshot.py` не сообщает о расхождении `rules` | правила отличаются |
| `sudo -u cpe python3 system/snapshot.py create --stage smoke --model-kind ollama --model-store <каталог>` | создан `v001`, отказа нет | отказ (опись неполная, имя не совпадает) |
| от `cpe-op`: `sudo -u cpe /usr/bin/python3 -I .../system/guard.py --manifest system/snapshots/curl-triage/v001/manifest.json -- smoke` | `smoke` прошёл: связь, формат, повторяемость, сеть закрыта; в журнале `run_requested` и `run_finished` | `smoke` не прошёл или открыт исходящий трафик |
| во время `smoke`: `sudo ss -tnp` | только loopback | есть внешние соединения |

## Шаг 9. Ограниченный DEV-пилот [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| новый снимок `--stage pilot`; `guard.py ... -- pilot --tool PARADOX`, затем FALSIFIER и MINIATURE | три `dev_result` в журнале движка | ошибки подряд, неразобранных ответов > 5% |
| `guard.py ... -- report --run-id <id>` для каждого | таблицы ошибок, категорий и интервалов | — |
| ручной разбор спорных случаев человеком (`PROTOCOL.md`) | записанный вывод с `evidence_level = INDEPENDENTLY_RECHECKED` | — |

**После шага 9 — стоп.** Решение о `select-baseline` и тем более о `confirm` принимается отдельно, после того как будут закрыты пункты раздела 5 `SYSTEM_PLAN.md`.
