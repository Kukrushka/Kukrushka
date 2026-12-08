# Эрдёш №20 (подсолнухи): мост от теоремы OpenAI к формулировке Formal Conjectures (2026-12-08)

**Что сделано.** `lean_check/Erdos20Bridge.lean` доказывает `erdos_20_of_oai : OAIStatement → FC.Erdos20`.
- `OAIStatement` — дословная формулировка `OAI.Combinatorics.Sunflower.erdosRadoSunflower` из
  openai/math `lean/ComparatorChallenges/Sunflower.lean` (коммит 231fff3d), во вселенной 0.
- `FC.Erdos20` — дословная `Erdos20.erdos_20` из google-deepmind/formal-conjectures (коммит 599cfdf),
  там она «research open»; `f` и `IsSunflower` скопированы оттуда же.
- Собирается (Lean 4.34.1, Mathlib d13f23b), аксиомы `[propext, Classical.choice, Quot.sound]`.
- Проверка подстановки: с заданием OpenAI (теорема со `sorry` только как заглушка типа)
  `erdos_20_of_oai (fun r hr => erdosRadoSunflower.{0} r hr)` проходит без правок, то есть формулировка совпадает.
- Случаи 0, 1, 2 лепестка разобраны отдельно (f ≤ 2); для r ≥ 3 берётся c = C + 2,
  потому что C^n + 1 ≤ (C+1)^n < (C+2)^n.

**Чего нет.** Само доказательство OpenAI здесь не собрано: замыкание импортов — 7273 файла,
это примерно 30–40 ГБ сборки, а у этой машины ~10 ГБ свободно. Это нужно делать на GX10 или Mac:
`python3 lab/lab.py lean <openai/math> ComparatorChallenges/Sunflower.json`.

**Новизна: нет.** В Formal Conjectures уже открыты PR #9519 (7 дек 2026, «close open erdos_20 with exact
kernel-verified Lean 4 bridge») и #8482 (27 ноя, «mark the sunflower problem as solved»).
Результат OpenAI (24 ноя 2026) широко обсуждается (Гауэрс, Ааронсон); isitsolved.com: «Claimed. Not yet checked».

**Как нашли.** Сравнили 226 главных результатов OpenAI (`lean/formalization.yaml`) со ссылками из FC:
FC ссылается только на 21. Среди остальных — подсолнухи (Эрдёш 20, $1000), классификация евклидовых
рамсеевских множеств, контрпример к сферической гипотезе Грэма, оценка независимости для K_r-свободных
графов, египетские дроби, ω = 9/4 и др.
