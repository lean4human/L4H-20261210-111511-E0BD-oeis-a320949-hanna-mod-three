import Mathlib.RingTheory.PowerSeries.Inverse
import Mathlib.Topology.Instances.Rat
import Mathlib.Topology.Algebra.InfiniteSum.Defs

open PowerSeries

/-- The summand in the defining equation of OEIS A320949. -/
noncomputable def HannaA320949Target.summand (A : PowerSeries ℚ) (j : ℕ) : PowerSeries ℚ :=
  (1 + X : PowerSeries ℚ) ^ (j ^ 2) * ((1 + A) ^ (j + 1))⁻¹

/-- The normalized equation, summed coefficientwise in ℚ. -/
def HannaA320949Target.IsGF (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 1 ∧
    ∀ k : ℕ, HasSum (fun j : ℕ => coeff k (HannaA320949Target.summand A j))
      (coeff k (1 : PowerSeries ℚ))

/-- A normalized solution exists, and every positive-degree coefficient of any such solution is a multiple of 3 in ℤ. -/
def wishpool_target_prop : Prop :=
  (∃ A : PowerSeries ℚ, HannaA320949Target.IsGF A) ∧
    ∀ A : PowerSeries ℚ, HannaA320949Target.IsGF A →
      ∀ n : ℕ, 0 < n → ∃ z : ℤ, coeff n A = (3 * z : ℤ)
