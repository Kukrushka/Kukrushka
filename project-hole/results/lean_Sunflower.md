# Lean-проверка: Sunflower

Репозиторий: /home/user/openai/math @ `231fff3d84657fd4e36282e32c099d048bbe6b68`; задание `ComparatorChallenges/Sunflower.json`

Замыкание импортов: 7273 файлов; внешние пакеты: FixedPointTheorems, Lean, Lemmata, Mathlib, Std
Нужны пакеты кроме Mathlib: FixedPointTheorems, Lemmata; подключаю напрямую: fixed-point-theorems, lemmata (остальные — транзитивно)
Опасные конструкции (axiom/sorry/native_decide/…): 70
  - OAI.Computability.BorderVNP.BranchMixture:31: /-- Over a sufficiently large finite grid, the weighted equations admit exactly `h`
  - OAI.Computability.BorderVNP.BranchPoleRatio:44: /-- The graph equations admit exactly the ratios at points where the denominator is nonzero. -/
  - OAI.Computability.BorderVNP.CoverLorentzHopCatalog:7: Their finitely many endpoint pairs admit the normalized midpoint presentation
  - OAI.Computability.BorderVNP.CrossingDescent:109: primes admit an exact shortening on the same terminal dimensions over a finite
  - OAI.Computability.BorderVNP.CrossingGadgetReduction:47: fixed auxiliary gadgets admit a common good reduction of bounded extension degree. -/
  - OAI.Computability.BorderVNP.CrossingPaddedModes:7: possible derivative order. Inactive orders admit just the all-zero packet. This padding
  - OAI.Computability.BorderVNP.CubeIdentity:66: /-- Arbitrarily large block widths admit the cube identity. The term index consists of
  - OAI.Computability.BorderVNP.CubePhysicalPublicContraction:49: /-- All fields admit fixed physical cube tables at arbitrarily large block
  - OAI.Computability.BorderVNP.DiagonalCalendarOriginalSelectionWriter:105: let admit := mkAppN (← mkConstWithLevelParams ``SignedCalendarAt.frozenRouteAllowedForOwner)
  - OAI.Computability.BorderVNP.DiagonalCalendarOriginalSelectionWriter:110: (← service ``SignedCalendarAt.issuedSourceExteriorOfCandidates) admit data[1]! (← sourceInput physic
  - OAI.Computability.BorderVNP.DiagonalLocatedSignedGrid:93: /-- The same label rows admit the boundary packets for this physical team count. -/
  - OAI.Computability.BorderVNP.DiagonalNativePackedProduct:55: counts only choices that its actual bounded native runs admit. -/
  - OAI.Computability.BorderVNP.DiagonalOriginalPrefixRuns:34: /-- A single real team and raw prefix admit the native finish setup on
  - OAI.Computability.BorderVNP.DiagonalPhysicalGeometryClock:29: /-- At the chosen stretched batch, admit the genuine interpreter at any numerical
  - OAI.Computability.BorderVNP.DiagonalSeedRouteHeader:119: processor word admit every genuine seed profile and compact cube declaration,
  - OAI.Computability.BorderVNP.DiagonalSignedDemandCapacity:29: local notation "admit" => Boundary.Good (S:=S) (start:=d+1)
  - OAI.Computability.BorderVNP.DiagonalSignedDemandCapacity:52: local notation "bottom" => (Subtype.mk initialState ready : Admissible admit 0)
  - OAI.Computability.BorderVNP.DiagonalSignedDemandPacket:32: local notation "admit" => Boundary.Good (S:=S) (start:=d+1)
  - OAI.Computability.BorderVNP.DiagonalSignedDemandPacket:51: (ready : admit 0 (Boundary.seedState S G d order pos copies table words)),
  - OAI.Computability.BorderVNP.DiagonalSignedDemandPacket:54: let bottom : Admissible admit 0 := ⟨_,ready⟩
Версии пакетов совпадают с манифестом автора: да
Патч fixed-point-theorems-lean4341.patch: НЕ применён: error: patch failed: FixedPointTheorems/apply_cubical_sperner.lean:1
error: FixedPointTheorems/apply_cubical_sperner.lean: patch does not apply
error: patch failed: FixedPointTheorems/brouwer.lean:1
e
Патч lemmata-lean4341.patch: НЕ применён: error: patch failed: lean/Lemmata/FockCircuits/CrossingCircuit.lean:84
error: lean/Lemmata/FockCircuits/CrossingCircuit.lean: patch does not apply
error: patch failed: lean/Lemmata/FockCircuits/Dualit
Сборка решения: ОШИБКА
  - error: Lean exited with code 137
  - error: Lean exited with code 137
  - error: Lean exited with code 137
  - error: Lean exited with code 137
  - error: Lean exited with code 137
  - error: build failed
