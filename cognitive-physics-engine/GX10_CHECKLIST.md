# Чек-лист подготовки GX10 (под наблюдением человека)

**Ни один шаг ещё не выполнен.** Каждый шаг остаётся UNKNOWN, пока он не пройден на самой GX10 и его результат не записан в журнал проекта с `where = gx10` и `evidence_level = CONFIRMED_ON_GX10`. Облачные тесты, симуляции, тесты guard и документальный аудит этот чек-лист не заменяют и безопасность на GX10 не доказывают.

Правила:
- каждый шаг выполняет или подтверждает человек;
- при любом условии остановки дальше не идём: записываем событие `FAILED` или `BLOCKED` и разбираемся;
- **[разрешение]** — нужно отдельное «да» человека непосредственно перед шагом;
- `confirm`, `loop` и `once` не запускаются: `guard.py` их блокирует;
- открытые проблемы перечислены в `SYSTEM_PLAN.md`, раздел 12. Главная — **LEAK-001**: метки HOLDOUT доступны на чтение всем.

Пути — предложение: репозиторий `/srv/cpe/repo`, скрипты для пользователя исполнителя `/srv/cpe/exec`, носитель копии `/media/BACKUP`, ключ `/media/KEY`.

---

## Часть А. Без модели и без исполнителя

В части А не запускаются ни модель, ни сервер модели, ни `executor_runner.py`, ни враждебные тесты.

### А1. Инвентаризация машины (только чтение)

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `uname -m; cat /etc/os-release` | `aarch64`; ОС записана | не aarch64 |
| `python3 --version` | ≥ 3.11 | меньше 3.11 |
| `nvidia-smi; free -g; df -h` | записано | места меньше, чем модель + 2× копия |
| `command -v git unshare setpriv prlimit nft visudo age sudo` | всё найдено | чего-то нет: ставить только с **[разрешения]** |
| `sysctl kernel.apparmor_restrict_unprivileged_userns 2>/dev/null; cat /proc/sys/user/max_user_namespaces` | значения записаны | — (оценка в Б1) |
| `sudo nft list ruleset; getent passwd \| cut -d: -f1,3` | текущие правила и пользователи записаны | — |

### А2. Фактические владельцы и права (только чтение)

Выполнить для **всех** мест, где уже лежат репозиторий, данные curl или модели (если их нет, пропустить):

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `stat -c '%A %U:%G %n' <репо> <репо>/verify-layer/data <репо>/verify-layer/data/labels.json <репо>/cognitive-physics-engine/data <каталог моделей>` | записано как есть | — |
| `find <репо> -type f -perm -o=r \| wc -l` и `find <репо>/verify-layer/data -perm -o=r` | записано. После обычного `git clone` ожидается, что файлы **доступны на чтение всем**: git хранит их с режимом 100644 | — (это и есть LEAK-001; закрывается в А3) |
| `ls -ld /home/* /srv /srv/*` | записано | — |

### А3. Пользователи и закрытие доступа к данным [разрешение]

| Действие | Проверка | Стоп, если |
|---|---|---|
| создать пользователей: `cpe` (движок), `cpe-exec` (исполнители, без shell), оператор `cpe-op` | `id cpe cpe-exec cpe-op` | — |
| клонировать с закрытой маской: `sudo -u cpe sh -c 'umask 077 && git clone <источник> /srv/cpe/repo'` | `stat -c %A /srv/cpe/repo` → `drwx------` | — |
| если код должен читать оператор: группа `cpe-read`, `chmod 750` только на `cognitive-physics-engine/{engine,catalog,system}`. `verify-layer/data` и `cognitive-physics-engine/data` остаются `700`, владелец `cpe` | `find /srv/cpe/repo/verify-layer/data /srv/cpe/repo/cognitive-physics-engine/data -perm /g=r,o=r` → **пусто** | не пусто |
| старые копии репозитория на машине (из А2) удалить **[разрешение]** или закрыть так же | `find / -name labels.json -path '*verify-layer*' 2>/dev/null` → только `/srv/cpe/repo/...` | есть другие копии, доступные на чтение |
| проверка от каждого пользователя: `for u in cpe-exec cpe-op; do sudo -u $u test -r /srv/cpe/repo/verify-layer/data/labels.json && echo "LEAK $u"; done` | ничего не выведено | выведено `LEAK` — **стоп: модель и исполнитель не запускаются** |

### А4. Аудит доступов от реального пользователя исполнителя (только чтение)

Это **не** запуск исполнителя: `exec_access_audit.py` только проверяет права (`os.access`) и не открывает содержимое файлов.

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `sudo install -d -o root -m 755 /srv/cpe/exec && sudo install -m 644 /srv/cpe/repo/cognitive-physics-engine/system/gx10/exec_access_audit.py /srv/cpe/exec/` | файл на месте | — |
| `sudo -u cpe-exec python3 -I /srv/cpe/exec/exec_access_audit.py --roots / --out /tmp/audit-exec.json` | `sensitive_readable` пуст (ничего из репозитория, `verify-layer/data`, `data/`, журналов, моделей, ключей, конфигураций); `writable_dirs` — только `/tmp`, `/var/tmp`, `/dev/shm` | **любой** чувствительный путь читается или есть другая папка для записи — **стоп** |
| тот же аудит от `cpe-op` (и от пользователя сервера модели, когда он появится в Б2) | `verify-layer/data` и `data/` не читаются | читаются — **стоп** |
| результат записать событием с sha256 файла аудита, `where = gx10` | LEAK-001 закрыта **на GX10** | — |

### А5. Резервная копия и восстановление с другого носителя [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `age-keygen -o /media/KEY/cpe.key` (ключ **не** на GX10 и **не** в git) | ключ на отдельном носителе | ключ попал в репозиторий |
| `sudo -u cpe python3 system/backup.py create --dest /media/BACKUP/cpe-<дата> --age-recipient <ключ>` | без «possible secrets», `encrypted: true` | найден секрет |
| `python3 system/backup.py verify --backup /media/BACKUP/cpe-<дата> --restore-to /srv/cpe/restore-test --age-identity /media/KEY/cpe.key` | `"ok": true`, `problems: []`; тесты в копии используют поддельную модель | любая проблема |
| права восстановленной копии: `find /srv/cpe/restore-test -perm -o=r \| head` | пусто (иначе копия повторяет LEAK-001) | не пусто |
| событие с sha256 копии и HEAD, `where = gx10`; удалить тестовую копию **[разрешение]** | — | — |

### А6. sudo и файрвол без модели [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `visudo -cf system/gx10/sudoers.cpe`, затем `sudo install -m 440 system/gx10/sudoers.cpe /etc/sudoers.d/cpe` | `sudo -l -U cpe-op` показывает только `guard.py` | разрешено что-то ещё |
| `sudo -u cpe-op sudo -u cpe /usr/bin/python3 /srv/cpe/repo/cognitive-physics-engine/engine/run.py smoke` | отказ sudo | sudo разрешил |
| вписать реальные uid в `system/gx10/nft-cpe.conf`; `sudo nft -c -f ...`, затем `sudo nft -f ...` | таблица `inet cpe` есть | ошибка |
| `sudo ENGINE_USER=cpe MODEL_USER=ollama ops/check_firewall.sh` | проверки 1 и 3 пройдены. Проверки 2 и 4 на этом шаге не пройдут: сервера модели ещё нет. Если проверка 1 пишет `MISSING`, а `nft list ruleset` показывает uid числами, сверить вручную (UNKNOWN) | проверка 3 не прошла |

### А7. Тесты без модели и без исполнителя

| Команда (от `cpe`) | Ожидается | Стоп, если |
|---|---|---|
| `python3 tests/test_engine.py` | 25 тестов, поддельная модель | любой не прошёл |
| `python3 system/test_system.py` | 18 тестов | любой не прошёл |
| `python3 system/check_state.py` | `OK` | не `OK` |

**Переход к части Б** допускается только если:
- все шаги А1–А7 пройдены на GX10 и записаны;
- LEAK-001 закрыта на GX10 (А3, А4);
- человек записал решение `permission` на часть Б.

---

## Часть Б. Запускаются исполнитель или модель

### Б1. Исполнитель и границы ОС [разрешение]

Здесь впервые запускается исполнитель, в том числе нарочно враждебный тестовый скрипт.

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `unshare --map-current-user -n true` от `cpe-exec` | без ошибки | ошибка (AppArmor и т. п.): сетевая изоляция исполнителя не работает, исполнители выключены |
| `sudo python3 system/test_os_boundaries.py` | 8 тестов `ok`. Враждебной задаче запрещены: чтение файлов root, запись в защищённую папку, интернет, loopback, `kill`, `setuid`, лимиты. Разрешены (известные пределы): чтение файлов, доступных всем, `/tmp`, запуск программ | любое «запрещено» оказалось разрешено |
| от `cpe`: `sudo -u cpe-exec /usr/bin/python3 -I /srv/cpe/exec/executor_runner.py float_sum_error '{"n":1000,"seed":1}'` | `exit 0`, JSON | ошибка |

### Б2. Одна модель [разрешение: какая, источник, размер, лицензия]

| Действие | Ожидается | Стоп, если |
|---|---|---|
| человек выбирает одну модель и записывает `permission` | — | — |
| установить сервер и скачать модель. Правило nftables снимается только для `OLLAMA_UID` и сразу возвращается | `ollama list` показывает модель; `sudo nft list table inet cpe` — правило на месте | правила нет |
| каталог моделей: владелец — пользователь сервера, `chmod -R go-rwx`; повторить аудит А4 от `cpe-exec` и `cpe-op` | модели не читаются | читаются |
| аудит А4 от пользователя сервера модели | `verify-layer/data` и `data/` не читаются | читаются — **стоп** |
| `python3 system/model_inventory.py --kind ollama --store <каталог> --name <имя:тег>` | `missing: []`, `all_files_verified: true` | любое поле в `missing` |
| человек читает текст лицензии (sha256 из описи) и записывает решение | использование разрешено | не разрешено или неясно |
| `check_firewall.sh` полностью; `sudo -u cpe-op curl -m3 http://127.0.0.1:11434/api/tags` | `ALL CHECKS PASSED`; у `cpe-op` соединение отклонено | `cpe-op` достучался до модели |

### Б3. `smoke` [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| `config.toml` из примера, вписать имя модели; `[rules]` не трогать | — | — |
| `sudo -u cpe python3 system/snapshot.py create --stage smoke --model-kind ollama --model-store <каталог>` | создан `v001` | отказ |
| `sudo -u cpe /usr/bin/python3 -I .../system/guard.py --manifest .../v001/manifest.json -- smoke` (от `cpe-op`) | `smoke` прошёл; в журнале `run_requested` и `run_finished` | не прошёл или есть внешние соединения (`sudo ss -tnp`) |

### Б4. Ограниченный DEV-пилот [разрешение]

| Команда | Ожидается | Стоп, если |
|---|---|---|
| снимок `--stage pilot`; `guard.py ... -- pilot --tool PARADOX`, затем FALSIFIER и MINIATURE | три `dev_result` | ошибки подряд; неразобранных ответов > 5% |
| `guard.py ... -- report --run-id <id>` | таблицы | — |
| ручной разбор спорных случаев (`PROTOCOL.md`) | записанный вывод | — |

**После Б4 — стоп.** Решения о `select-baseline` и тем более о `confirm` принимаются отдельно (`SYSTEM_PLAN.md`, разделы 5 и 12).
