import Mathlib

def marcusPolygonal (k m : Nat) : Nat :=
  m + (k - 2) * Nat.choose m 2

def marcusNonpolygonal (n : Nat) : Prop :=
  ¬ ∃ k : Nat, 2 < k ∧ ∃ m : Nat, 2 < m ∧ n = marcusPolygonal k m

def wishpool_target_prop : Prop :=
  (marcusNonpolygonal 3 ∧ marcusNonpolygonal 4 ∧ marcusNonpolygonal 5 ∧ 3 ^ 2 + 4 ^ 2 = 5 ^ 2) ∧
    ∀ x y z : ℕ, 0 < x → 0 < y → x ^ 2 + y ^ 2 = z ^ 2 →
      marcusNonpolygonal x → marcusNonpolygonal y → marcusNonpolygonal z →
        ({x, y} : Finset ℕ) = {3, 4} ∧ z = 5
