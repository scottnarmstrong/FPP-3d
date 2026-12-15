module

public import FPP3.Braids.CommonProfileCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a common rational cut for two nearby profile endpoints
-/

@[expose] public section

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


def dyadicRat (k : ℕ) : ℚ := ((2:ℚ)^k)⁻¹

theorem dyadicRat_cast (k : ℕ) : (dyadicRat k : ℝ) = dyadicSize k := by
  simp [dyadicRat,dyadicSize]

theorem dyadicRat_pos (k : ℕ) : 0 < dyadicRat k := by
  unfold dyadicRat
  positivity

theorem common_arrival_cut (h : |(b:ℝ)-a| ≤ dyadicSize k/2) :
    ((a:ℝ) ≤ dyadicSize k ∧ (b:ℝ) ≤ dyadicSize k) ∨ ∃ u : ℚ,
      0 ≤ u ∧ u < a ∧ (a:ℝ)-u ≤ dyadicSize k ∧ dyadicSize k/2 ≤ (b:ℝ)-u ∧
        (b:ℝ)-u ≤ dyadicSize k := by
  let t := min a b
  let u := t - dyadicRat (k+1)
  have he : (u:ℝ) = (t:ℝ) - dyadicSize k/2 := by
    unfold u
    rw [Rat.cast_sub,dyadicRat_cast,dyadicSize_half]
  have hl : (t:ℝ) ≤ a := by exact_mod_cast min_le_left a b
  have hr : (t:ℝ) ≤ b := by exact_mod_cast min_le_right a b
  have hnear : (a:ℝ) - t ≤ dyadicSize k/2 ∧ (b:ℝ)-t ≤ dyadicSize k/2 := by
    rcases le_total a b with hab|hab
    · rw [show t = a from min_eq_left hab,sub_self]
      exact ⟨(abs_nonneg _).trans h,(abs_le.mp h).2⟩
    rw [show t = b from min_eq_right hab,sub_self]
    exact ⟨by linarith only [(abs_le.mp h).1],(abs_nonneg _).trans h⟩
  obtain ⟨h₁,h₂⟩ := hnear
  by_cases hu : 0 ≤ u
  · right
    have ha : u < a := by
      exact_mod_cast (show (u:ℝ) < a by linarith only [he,hl,dyadicSize_pos k])
    exact ⟨u,hu,ha,by linarith only [he,h₁],by linarith only [he,hr],
      by linarith only [he,h₂]⟩
  have h₀ : (u:ℝ) < 0 := by exact_mod_cast (lt_of_not_ge hu)
  exact Or.inl ⟨by linarith only [h₀,he,h₁],by linarith only [h₀,he,h₂]⟩

theorem common_departure_cut (h : |(b:ℝ)-a| ≤ dyadicSize k/2) :
    (1-(a:ℝ) ≤ dyadicSize k ∧ 1-(b:ℝ) ≤ dyadicSize k) ∨ ∃ u : ℚ,
      u ≤ 1 ∧ a < u ∧ (u:ℝ)-a ≤ dyadicSize k ∧ dyadicSize k/2 ≤ (u:ℝ)-b ∧
        (u:ℝ)-b ≤ dyadicSize k := by
  have ht : |((1-b:ℚ):ℝ)-((1-a:ℚ):ℝ)| ≤ dyadicSize k/2 := by
    rw [Rat.cast_sub,Rat.cast_sub,sub_sub_sub_cancel_left,abs_sub_comm]
    exact h
  rcases common_arrival_cut ht with he|⟨u,hu,ha,hl,hr,hb⟩
  · left
    simpa only [Rat.cast_sub,Rat.cast_one] using he
  right
  simp only [Rat.cast_sub,Rat.cast_one] at hl hr hb
  refine ⟨1-u,by linarith only [hu],by linarith only [ha],?_⟩
  rw [Rat.cast_sub,Rat.cast_one]
  exact ⟨by linarith only [hl],by linarith only [hr],by linarith only [hb]⟩

end FPP3
