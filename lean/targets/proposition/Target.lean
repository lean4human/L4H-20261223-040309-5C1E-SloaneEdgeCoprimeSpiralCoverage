import Mathlib.Data.Nat.Sqrt
import Mathlib.Data.Nat.GCD.Basic

def edgeSpiralCell (k : ℕ) : ℤ × ℤ :=
  if k = 0 then (0, 0) else
  let r : ℤ := (↑((Nat.sqrt k + 1) / 2 : ℕ))
  let d : ℤ := (k : ℤ) - (2 * r - 1) ^ 2
  if d < 2 * r then (r, r - 1 - d)
  else if d < 4 * r then (3 * r - 1 - d, -r)
  else if d < 6 * r then (-r, d - 5 * r + 1)
  else (d - 7 * r + 1, r)

def edgeSpiralNear (i j : ℕ) : Prop :=
  let u := edgeSpiralCell i
  let v := edgeSpiralCell j
  (u.1 - v.1).natAbs + (u.2 - v.2).natAbs = 1

def edgeSpiralFits (a : ℕ → ℕ) (j x : ℕ) : Prop :=
  0 < x ∧ ∀ i < j, a i ≠ x ∧ (edgeSpiralNear i j → Nat.Coprime x (a i))

def edgeSpiralStep (a : ℕ → ℕ) (j : ℕ) : Prop :=
  edgeSpiralFits a j (a j) ∧ ∀ x : ℕ, edgeSpiralFits a j x → a j ≤ x

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, a 0 = 1 ∧ (∀ j : ℕ, 0 < j → edgeSpiralStep a j) ∧
    ∀ m : ℕ, 0 < m → ∃ j : ℕ, a j = m
