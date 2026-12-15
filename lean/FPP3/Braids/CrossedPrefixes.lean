module

public import FPP3.Braids.EntranceDelay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of two prefixes near a positive time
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


theorem Arrives.cross_compare (hw : Arrives X ℓ p c z w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (ha : 0 < a) (hb : 0 < b) (ht : a ≤ c)
    (x : BraidSpace) :
    arrivalPrice X ℓ p b x - arrivalPrice X ℓ p a (w a) ≤
      rationalCost X 0 b (w 0) x - rationalCost X 0 a (w 0) (w a) := by
  have he := ((hw.split hc hX hℓ ha.le ht).1).min_endpoint hX hℓ ha
  have hh := (arrivalPrice_attained hX hℓ p x hb).2 (mem_range_self (w 0))
  rw [rationalCost_apply _ ha,rationalCost_apply _ hb]
  rw [initialPrice] at he
  linarith only [he,hh]

theorem Arrives.cross_modulus (hw : Arrives X ℓ p c z w) (hc : RationalComposes X)
    (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ) (hm : RationalModulus X 0 c α B η ε)
    (hα : 0 < α) (hη : 0 < η) (ha : α ≤ (a:ℝ)) (hb : α ≤ (b:ℝ))
    (ht : a ≤ c) (hu : b ≤ c) (hh : |(a:ℝ)-b| ≤ η)
    (h₀ : ‖w 0‖ ≤ B) (h₁ : ‖w a‖ ≤ B) (h₂ : ‖x‖ ≤ B) (hd : dist (w a) x ≤ η) :
    arrivalPrice X ℓ p b x - arrivalPrice X ℓ p a (w a) ≤ ε := by
  have ha' : α ≤ (a:ℝ)-((0:ℚ):ℝ) := by simpa
  have hb' : α ≤ (b:ℝ)-((0:ℚ):ℝ) := by simpa
  have he := hm 0 a 0 b le_rfl ht ha' le_rfl hu hb' (w 0) (w a) (w 0) x h₀ h₁ h₀ h₂
    (by simpa using hη.le) hh (by simpa using hη.le) hd
  exact (hw.cross_compare hc hX hℓ (rational_gap_pos hα ha')
    (rational_gap_pos hα hb') ht x).trans (abs_le.mp he).2

theorem prefix_gap_small (hw : Arrives X ℓ p c y w) (hz : Arrives X ℓ q c z w')
    (hc : RationalComposes X) (hX : GlobalEnvelope X) (hℓ : 0 ≤ ℓ)
    (hm : RationalModulus X 0 c α B η ε) (hα : 0 < α) (hη : 0 < η)
    (ha : α ≤ (a:ℝ)) (hb : α ≤ (b:ℝ)) (ht : a ≤ c) (hu : b ≤ c) (hh : |(a:ℝ)-b| ≤ η)
    (h₀ : ‖w 0‖ ≤ B) (h₁ : ‖w a‖ ≤ B) (h₂ : ‖w' 0‖ ≤ B) (h₃ : ‖w' b‖ ≤ B)
    (hd : dist (w a) (w' b) ≤ η) :
    entranceDelay X ℓ p q c z - entranceDelay X ℓ p q c y ≤ 2*ε := by
  have ha' : 0 ≤ a := by exact_mod_cast hα.le.trans ha
  have hb' : 0 ≤ b := by exact_mod_cast hα.le.trans hb
  have h₄ := hw.delay_le hc hX hℓ q ha' ht
  have h₅ := hz.delay_ge hc hX hℓ p hb' hu
  have h₆ := hw.cross_modulus hc hX hℓ hm hα hη ha hb ht hu hh h₀ h₁ h₃ hd
  have h₇ := hz.cross_modulus hc hX hℓ hm hα hη hb ha hu ht
    ((abs_sub_comm _ _).trans_le hh) h₂ h₃ h₁ ((dist_comm _ _).trans_le hd)
  unfold entranceDelay at *
  linarith only [h₄,h₅,h₆,h₇]

end FPP3
