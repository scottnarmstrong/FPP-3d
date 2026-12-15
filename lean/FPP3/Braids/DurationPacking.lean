module

public import FPP3.Braids.CrossingProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fitting independent short crossings into a unit step
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}

theorem duration_packing (ha : 0 < a) (ha' : (a:ℝ) ≤ 1) :
    ∃ n : ℕ, 1 ≤ n ∧ (n:ℚ)*a ≤ 1 ∧ 1- (n:ℝ)*a ≤ (a:ℝ) ∧
      1/2 ≤ (n:ℝ)*a ∧ (n:ℝ) ≤ 1/(a:ℝ) := by
  have he : 0 < (a:ℝ) := by exact_mod_cast ha
  let n := ⌊1/(a:ℝ)⌋₊
  have hn : 1 ≤ n := Nat.le_floor (by rw [Nat.cast_one]; exact (one_le_div he).mpr ha')
  have hf : (n:ℝ) ≤ 1/(a:ℝ) := Nat.floor_le (by positivity)
  have ht := (le_div_iff₀ he).mp hf
  have hu := (div_lt_iff₀ he).mp (show 1/(a:ℝ) < (n:ℝ)+1 from Nat.lt_floor_add_one _)
  have hw : (a:ℝ) ≤ (n:ℝ)*a :=
    le_mul_of_one_le_left he.le (by exact_mod_cast hn)
  refine ⟨n,hn,?_,by linarith only [hu],by linarith only [hu,hw],hf⟩
  exact_mod_cast ht

theorem packed_crossing (hν : ScaledModel ν ρ)
    (hC : 0 ≤ C) (hshort : ∀ a b : ℚ, a < b → (b:ℝ)-a ≤ δ →
      1/2 ≤ (ν : Measure RationalField).real (ballCrossing a b 1 C))
    (ha : 0 < a) (ha' : (a:ℝ) ≤ 1) (ha'' : (a:ℝ) ≤ δ) (hv : 0 ≤ v)
    (h : v ≤ (ν : Measure RationalField).real (ballCrossing 0 a 1 D))
    (hD : D ≤ -(2*(H+C))*(a:ℝ)) (hH : 0 ≤ H) :
    ∃ n : ℕ, (n:ℝ) ≤ 1/(a:ℝ) ∧
      v^n/2 ≤ (ν : Measure RationalField).real (ballCrossing 0 1 1 (-H)) := by
  obtain ⟨n,hn,ht,hu,hl,hf⟩ := duration_packing ha ha'
  refine ⟨n,hf,repeated_crossing_remainder hν ha hv h hn ht hC ?_ ?_⟩
  · have he := mul_le_mul_of_nonneg_left hD (Nat.cast_nonneg n)
    have hg := mul_le_mul_of_nonneg_left hl (show 0 ≤ 2*(H+C) by positivity)
    linarith only [he,hg]
  intro hx
  refine hshort _ _ hx ?_
  push_cast
  exact hu.trans ha''

end FPP3
