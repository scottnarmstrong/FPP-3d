module

public import FPP3.Braids.AdjustmentRank
public import FPP3.Braids.GuideSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fitting the smaller boxes into a fixed fraction of the parent record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}


def BandDuration (t₀ a b : ℚ) (α : ℝ) : Prop :=
  α*(t₀:ℝ) ≤ (b:ℝ)-a ∧ (b:ℝ)-a ≤ t₀

theorem NestedUnits.schedule (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (ht : 40*exp (-T) ≤ α) (hα : BandDuration t₀ a b α) :
    ∃ k, GuideSchedule a b r k := by
  obtain ⟨_,h₀,_,hr,_,_,_,_,_,_,_,hu,_⟩ := h
  have hh : 40*(r:ℝ) ≤ (b:ℝ)-a := by
    linarith only [(div_le_iff₀ h₀).mp hu,mul_le_mul_of_nonneg_right ht h₀.le,hα.1]
  exact guide_schedule (by exact_mod_cast hr) (by exact_mod_cast hh)

theorem NestedUnits.cap (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hα : BandDuration t₀ a b α) (hs : GuideSchedule a b r k) :
    2*k ≤ guideCap T := by
  obtain ⟨ht,h₀,_,hr,_,_,_,_,_,_,hl,_⟩ := h
  have hk : (0:ℚ) < k := by exact_mod_cast hs.2.2.1
  have hi := (le_div_iff₀ hk).mp hs.2.2.2.1
  have hh : 8*(r:ℝ)*k ≤ t₀ :=
    (show 8*(r:ℝ)*k ≤ (b:ℝ)-a by exact_mod_cast hi).trans hα.2
  have he := mul_le_mul_of_nonneg_right ((le_div_iff₀ h₀).mp hl) (Nat.cast_nonneg k)
  have hc : (2*(k:ℝ))*exp (-(6*T)) ≤ 1 := by
    refine le_of_mul_le_mul_right ?_ h₀
    rw [one_mul]
    linarith only [he,hh,h₀]
  rw [exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _),one_mul] at hc
  have hu := hc.trans ((exp_le_exp.mpr (by linarith only [ht] : 6*T ≤ 8*T)).trans
    (Nat.le_ceil _))
  exact_mod_cast hu

theorem NestedUnits.saving (h : NestedUnits T t₀ r W₀ Q₀ W Q)
    (hα : BandDuration t₀ a b α) (hs : GuideSchedule a b r k)
    (ht : 10*D*exp (-(T/5)) ≤ α) : D*Q₀ ≤ Q*k := by
  obtain ⟨_,h₀,_,hr,_,hq₀,_,_,_,_,_,_,_,hu⟩ := h
  have hk : (0:ℚ) < k := by exact_mod_cast hs.2.2.1
  have hi := (div_le_iff₀ hk).mp hs.2.2.2.2
  have hh : α*(t₀:ℝ) ≤ 10*(r:ℝ)*k :=
    hα.1.trans (by exact_mod_cast hi)
  have hs' : D*exp (-(T/5)) ≤ (r:ℝ)/(t₀:ℝ)*k := by
    rw [div_mul_eq_mul_div,le_div_iff₀ h₀]
    linarith only [hh,mul_le_mul_of_nonneg_right ht h₀.le]
  refine le_of_mul_le_mul_left ?_ (exp_pos (-(T/5)))
  linarith only [mul_le_mul_of_nonneg_right hs' hq₀.le,
    mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg k)]

end FPP3
