# Ряд Куксона–Хиллса сходится: доказательство в Lean (8 декабря 2026)

**Итог.** В Lean доказано, без `sorry`, что ряд Куксона–Хиллса Σ_{n≥1} 1/(n³ cos² n) сходится.
Формулировка дословно совпадает с `FlintCooksonHills.cookson_hills_series_converges` из Formal Conjectures.
Там она на 8 декабря 2026 помечена `research open`: файл прочитан с `main` в этот день. Флинт–Хиллс там же уже помечен
`research solved` со ссылкой на OpenAI.

## Из чего состоит доказательство

1. **Флинт–Хиллс.** Сходимость Σ 1/(n³ sin² n) — теорема OpenAI `flint_hills_summable`. Она опирается на их
   доказательство μ(π) = 2, которое мы проверили отдельно (`results/lean_PiExponent.md`, 870/870 модулей).
2. **Флинт–Хиллс ⇒ Куксон–Хиллс** (`lean_check/CooksonHills.lean`, наш файл, только Mathlib, 55 строк).
   sin 2x = 2 sin x cos x и sin² x ≤ 1, поэтому sin²(2x) ≤ 4 cos² x. Отсюда
   1/(n³ cos² n) ≤ 32 · 1/((2n)³ sin²(2n)).
   То есть ряд Куксона–Хиллса мажорируется чётным подрядом ряда Флинта–Хиллса, умноженным на 32.
3. **Склейка** (`lean_check/CooksonHillsFull.lean`): обе формулировки Formal Conjectures, Флинт–Хиллс и Куксон–Хиллс,
   выведены дословно.

## Проверка

- Сборка внутри проекта проверки π (`/root/lab-lean/PiExponent`, Lean 4.34.1, Mathlib как у OpenAI): успех.
- `#print axioms` для `cookson_of_flint`, `flint_hills_series_converges`, `cookson_hills_series_converges`:
  только `propext`, `Classical.choice`, `Quot.sound`.
- `leanchecker` по `LabCheck.CooksonHills` и `LabCheck.CooksonHillsFull`: exit 0.
- Формулировки сверены с файлом Formal Conjectures: тексты совпадают символ в символ.

## Что здесь не наше и чего это не покрывает

- **Математика не новая.** Вывод «Флинт–Хиллс ⇒ Куксон–Хиллс» элементарен и известен; он есть, например,
  на Math.SE, вопрос 5151474. Вся трудность — в μ(π) = 2, а это результат OpenAI.
- **Наше:** формальное доказательство в Lean, безусловное, в точной формулировке Formal Conjectures.
  Насколько мы нашли, такого ещё нет; в Formal Conjectures задача пока открыта.
- Доверие: кэш Mathlib; песочница Comparator (landrun) не запускалась, её установка не разрешена.

## Не сделано (нужно ваше согласие)

Сообщить в Formal Conjectures, например issue или PR, что `cookson_hills_series_converges` теперь доказуема.
Это внешнее действие.
