module

public import FPP3.Braids.UniformMarks
public import FPP3.Braids.NestedRadius
public import FPP3.Braids.SmallWindows
public import FPP3.Braids.LocalSlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# At intermediate radii the mark budget dominates the localization tolerances
-/

public section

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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}


theorem power_gap (hu : 0 < u) (hh : 0 < v) (hv : v^β ≤ u) :
    (v/u)^((1:ℝ)/5) ≤ v^((1-β)*((1:ℝ)/5)) := by
  rw [Real.rpow_mul hh.le]
  refine Real.rpow_le_rpow (by positivity) ?_ (by norm_num)
  rw [div_le_iff₀ hu]
  have he : v^(1-β) * v^β = v := by
    rw [← Real.rpow_add hh,sub_add_cancel,Real.rpow_one]
  exact he.symm.le.trans (mul_le_mul_of_nonneg_left hv (by positivity))

theorem mesh_record_gap (hβ : β < 1) (hγ : 0 ≤ γ) (hC : 0 ≤ C)
    (hf : ∀ u, 0 < u → u ≤ 1 → 0 < f u)
    (hr : ∀ d u : ℝ, 0 < d → d ≤ u → u ≤ 1 → f d / f u ≤ (d/u)^((1:ℝ)/5)) :
    ∀ᶠ n in atTop, ∀ u : ℝ, (dyadicSize n)^β ≤ u → u ≤ 1 →
      C * (f (dyadicSize n) * meshSteepness γ (dyadicSize n)) ≤ f u := by
  have hc := (powerBound_const hC).mul (powerBound_id.rpow hγ)
  have he := hc.mesh_small (mul_pos (sub_pos.mpr hβ) (by norm_num : (0:ℝ) < 1/5)) zero_lt_one
  filter_upwards [dyadicSize_small.eventually he] with n hn
  intro u hl hu
  have h₀ := dyadicSize_pos n
  have hd := dyadicSize_le n
  have h₁ : dyadicSize n ≤ u := (Real.rpow_one _).symm.le.trans
    ((Real.rpow_le_rpow_of_exponent_ge h₀ hd hβ.le).trans hl)
  have hp := h₀.trans_le h₁
  have ht := (hr _ _ h₀ h₁ hu).trans (power_gap hp h₀ hl)
  have hs := zero_le_one.trans (meshSteepness_one hγ h₀ hd)
  have hh := (mul_le_mul_of_nonneg_left ht (mul_nonneg hC hs)).trans hn
  rw [← mul_div_assoc,div_le_iff₀ (hf u hp hu),one_mul] at hh
  linarith only [hh]

theorem mesh_record_width (hν : MomentLimit ν) (hβ : β < 1) (hγ : 0 ≤ γ) :
    ∀ᶠ n in atTop, ∀ u : ℝ, (dyadicSize n)^β ≤ u → u ≤ 1 →
      2 * meshEntrance ν (1/5) γ n ≤ localWidth ν u :=
  mesh_record_gap hβ hγ (by norm_num : (0:ℝ) ≤ 2)
    (fun _ hp hu => localWidth_pos hν hp hu)
    (fun _ _ hp he hu => localWidth_small hν hp he hu)

theorem mesh_record_price (hν : MomentLimit ν) (hβ : β < 1) (hγ : 0 ≤ γ) (hC : 0 ≤ C) :
    ∀ᶠ n in atTop, ∀ u : ℝ, (dyadicSize n)^β ≤ u → u ≤ 1 →
      C * meshPrice ν (1/5) γ n ≤ localGauge ν u :=
  mesh_record_gap hβ hγ hC
    (fun _ hp hu => localGauge_pos hν hp hu)
    (fun _ _ hp he hu => localGauge_small hν hp he hu)

end FPP3
