module

public import FPP3.Braids.MotionTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Overlapping unit windows cover all chords of half the reference length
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem scale_window (k : ℕ) (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1)
    (hs : (b:ℝ)-a ≤ dyadicSize (k+1)) :
    ∃ i : Fin (2^(k+1)+1), (i.val:ℚ)/2 ≤ a/dyadicRat k ∧
      b/dyadicRat k ≤ (i.val:ℚ)/2 + 1 := by
  let t := 2*(a/dyadicRat k)
  have he := dyadicRat_pos k
  have ht : 0 ≤ t := by unfold t; positivity
  have ht' : t ≤ (2:ℚ)^(k+1) := by
    have hu : a ≤ 1 := hab.le.trans hb
    unfold t dyadicRat
    rw [div_inv_eq_mul,pow_succ]
    linarith only [mul_le_mul_of_nonneg_right hu (by positivity : 0 ≤ (2:ℚ)^k)]
  let i := ⌊t⌋₊
  have hi : (i:ℚ) ≤ t := Nat.floor_le ht
  have hi' : t < (i:ℚ)+1 := Nat.lt_floor_add_one _
  have hn : i ≤ 2^(k+1) := by exact_mod_cast hi.trans ht'
  refine ⟨⟨i,Nat.lt_succ_of_le hn⟩,?_,?_⟩
  · change (i:ℚ)/2 ≤ _
    unfold t at hi
    linarith only [hi]
  change _ ≤ (i:ℚ)/2 + 1
  have hd : (b-a)/dyadicRat k ≤ 1/2 := by
    apply (div_le_iff₀ he).mpr
    rw [dyadicSize_half] at hs
    have hu : b-a ≤ dyadicRat k/2 := by
      exact_mod_cast (show (b:ℝ)-a ≤ (dyadicRat k:ℝ)/2 by rwa [dyadicRat_cast])
    linarith only [hu]
  rw [sub_div] at hd
  unfold t at hi'
  linarith only [hd,hi']

theorem scaled_duration (k : ℕ) (h : (b:ℝ)-a ≤ dyadicSize k) :
    ((b/dyadicRat k:ℚ):ℝ)-((a/dyadicRat k:ℚ):ℝ) ≤ dyadicSize 0 := by
  rw [Rat.cast_div,Rat.cast_div,dyadicRat_cast,← sub_div]
  simpa only [dyadicSize,pow_zero,inv_one] using (div_le_one (dyadicSize_pos k)).mpr h

end FPP3
