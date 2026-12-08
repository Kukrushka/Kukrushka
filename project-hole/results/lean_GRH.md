# Независимая проверка Lean-доказательства гипотезы Римана и GRH (2026-12-08)

**Что проверялось.** github.com/lsernau/grh-lean, папка `grh-compact` (~76 тыс. строк), коммит
`72fead102f663d5c7a407964a13dc0cf9d977207`. По README: «The proof is Levent Alpöge's, with Claude»,
Lean-текст написан Claude; это сокращённая переработка Lean-доказательства Алпёге (alpo.ge/remark.pdf).
Авторы компактной редакции: Luke Sernau с коллегами из Anthropic и Claude (выложено 25 ноября 2026).
**Доказательство не наше** — мы его независимо собрали и проверили. Мы не первые: такую же внешнюю проверку
уже публиковал mrubinst.github.io/grh-lean-compact-check. Наш прогон — ещё один независимый повтор на другой машине.

## Итог

| Шаг | Результат |
|---|---|
| Сборка (`lake build`, Lean v4.35.0, Mathlib 56a0058 из кэша) | 9843/9843 задач, «Build completed successfully», 100 мин на 4 ядрах / 16 ГБ (README советует 24 ГБ — хватило 16) |
| Аксиомы всех пяти теорем (`scripts/PrintAxioms.lean`) | `[propext, Classical.choice, Quot.sound]` у каждой |
| Тип `riemannHypothesis` | ровно `RiemannHypothesis` из Mathlib: `∀ s, riemannZeta s = 0 → (¬∃ n, s = -2 * (n + 1)) → s ≠ 1 → s.re = 1/2`; `riemannZeta = HurwitzZeta.hurwitzZetaEven 0` (Mathlib) |
| Формулировки остальных четырёх | в `src/Statements.lean`, который импортирует только Mathlib; `Challenge.lean` (задание для Comparator) импортирует тот же файл и даёт те же имена |
| Поиск трюков мимо ядра | нет `sorry`, `native_decide`, `implemented_by`, `axiom`, `unsafe`, `addDecl`, `extern`, `debug.skipKernelTC`; совпадения «Kernel» — это математические имена (`Kernel.raises`), не мета-код |
| Повтор ядром (`leanchecker`) по всем 794 модулям проекта, по одному | **794/794 модулей, каждый exit 0** (включая `Statements` и `Main`), сверено со списком файлов `src`; 108 мин; журнал `results/grh_replay/replay.log` |

Пять теорем (`src/Main.lean`):
- `riemannHypothesis : RiemannHypothesis` — гипотеза Римана в формулировке Mathlib;
- `riemannZeta_eq_zero_re` — то же в развёрнутом виде;
- `LFunction_ne_zero_of_half_lt_re` — L(s, χ) ≠ 0 при Re s > 1/2 (кроме полюса), для любого модуля N ≥ 1 и любого характера Дирихле;
- `LFunction_eq_zero_re` — нули L(s, χ) в критической полосе лежат на Re s = 1/2 (GRH для L-функций Дирихле);
- `LFunction_eq_zero_re_of_isPrimitive` — частный случай примитивных χ.

## Чего проверка не покрывает

- Официальный Comparator (песочница landrun) не запускался: установка не разрешена. Сверка формулировок сделана вручную (общий `Statements.lean`, `#print` в окружении `Main`).
- Модули Mathlib взяты из кэша cache.mathlib.org на доверии и ядром не переигрывались.
- Сама математика (метод Алпёге) нами не проверялась по существу — только то, что Lean принимает доказательство заявленных утверждений.
- Новизна и признание сообществом — вне этой проверки.

## Как повторить

```bash
git clone https://github.com/lsernau/grh-lean && cd grh-lean/grh-compact
lake exe cache get && ulimit -s unlimited && lake build
lake env lean scripts/PrintAxioms.lean
for m in $(find src -name '*.lean' | sed 's|^src/||;s|\.lean$||;s|/|.|g'); do lake env leanchecker $m >/dev/null; echo "$m $?"; done
```
Пиковая память `leanchecker` на модуль ~7 ГБ; ~6–10 с на модуль.
