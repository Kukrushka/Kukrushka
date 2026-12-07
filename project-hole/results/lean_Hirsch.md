# Lean-проверка: Hirsch

> **УСТАРЕЛО (первая версия инструмента).** «НЕ СОВПАЛА» ниже — ошибка нашего `lab.py`, а не OpenAI: задание со своими
> определениями нельзя сравнивать по одним теоремам, и незакрытый `noncomputable section` ломал файл. Исправленная проверка
> (7 дек 2026, вручную на том же проекте): все 112 объявлений задания совпали с решением (тип и значение), все 6 теорем совпали,
> аксиомы [propext, Classical.choice, Quot.sound]; отрицательный контроль (подмена `≤`→`<` в графе) пойман. Отчёт будет пересобран.


Репозиторий: /home/user/openai/math @ `231fff3d84657fd4e36282e32c099d048bbe6b68`; задание `ComparatorChallenges/Hirsch.json`

Замыкание импортов: 159 файлов; внешние пакеты: Mathlib
Опасные конструкции (axiom/sorry/native_decide/…): 0
Сборка решения: УСПЕХ
Теорема `OAI.Geometry.Hirsch.main`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Теорема `OAI.Geometry.Hirsch.theorem_1_1`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Теорема `OAI.Geometry.Hirsch.superpolynomial_graph_diameter`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Теорема `OAI.Geometry.Hirsch.graph_diameter_beats_polynomials`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Теорема `OAI.Geometry.Hirsch.not_polynomialHirsch`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Теорема `OAI.Geometry.Hirsch.theorem_1_2`: формулировка задания НЕ СОВПАЛА; аксиомы None; лишние: ['?']
Контрольный файл упал:
error: LabCheck/Check.lean:175:0: Unexpected name `LabCheck` after `end`: The current section is unnamed
error: LabCheck/Check.lean:176:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.main
error: LabCheck/Check.lean:178:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.theorem_1_1
error: LabCheck/Check.lean:180:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.superpolynomial_graph_diameter
error: LabCheck/Check.lean:182:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.graph_diameter_beats_polynomials
error: LabCheck/Check.lean:184:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.not_polynomialHirsch
error: LabCheck/Check.lean:186:0: LAB_FAIL type mismatch LabCheck.OAI.Geometry.Hirsch.theorem_1_2
error: build failed
Повторная проверка ядром (leanchecker): 159/159 модулей OK

Не покрыто: песочница Comparator (landrun), доверие к кэшу Mathlib, соответствие формулировки смыслу задачи.
