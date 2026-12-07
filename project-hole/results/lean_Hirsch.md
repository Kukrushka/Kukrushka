# Lean-проверка: Hirsch

Репозиторий: /home/user/openai/math @ `231fff3d84657fd4e36282e32c099d048bbe6b68`; задание `ComparatorChallenges/Hirsch.json`

Замыкание импортов: 159 файлов; внешние пакеты: Mathlib
Опасные конструкции (axiom/sorry/native_decide/…): 0
Версии пакетов совпадают с манифестом автора: да
Сборка решения: УСПЕХ
Теорема `OAI.Geometry.Hirsch.main`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Теорема `OAI.Geometry.Hirsch.theorem_1_1`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Теорема `OAI.Geometry.Hirsch.superpolynomial_graph_diameter`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Теорема `OAI.Geometry.Hirsch.graph_diameter_beats_polynomials`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Теорема `OAI.Geometry.Hirsch.not_polynomialHirsch`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Теорема `OAI.Geometry.Hirsch.theorem_1_2`: формулировка задания СОВПАДАЕТ (defeq); аксиомы ['propext', 'Classical.choice', 'Quot.sound']; лишние: нет
Все объявления задания против решения (как Comparator): совпало 112, расхождений 0
Повторная проверка ядром (leanchecker): 159/159 модулей OK

Не покрыто: песочница Comparator (landrun), доверие к кэшу Mathlib, соответствие формулировки смыслу задачи.

Отрицательный контроль (вручную, 7 дек 2026): в копии задания `dim face ≤ moves` заменено на `<` в определении графа —
сравнение всех объявлений нашло 3 расхождения (`graph` и два его вспомогательных доказательства), а сравнение одних теорем
по-прежнему показывало «совпадает». Значит, проверка всех объявлений действительно нужна и работает.
