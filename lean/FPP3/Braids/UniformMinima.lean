module

public import FPP3.Braids.UniformWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform compactness of minimizing paths and moduli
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
variable {A : Set RationalField} {V : ℚ → ℝ} {μ : ProbabilityMeasure RationalField}
variable {μₙ : ℕ → ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

theorem UniformWindows.minima (h : UniformWindows A ρ C V)
    (a b : ℚ) (B : ℝ) (hα : 0 < α) :
    ∃ H, B ≤ H ∧ 0 ≤ H ∧ ∀ X ∈ A, CompactMinima X a b α B H := by
  obtain ⟨K,hK,hg⟩ := h.envelope a b
  let T := |(b:ℝ)-(a:ℝ)|
  let D := 2*B^2/α + K*(1+2*B)
  let H := confinementRadius T K B D
  refine ⟨max |B| H,(le_abs_self _).trans (le_max_left _ _),
    (abs_nonneg _).trans (le_max_left _ _),?_⟩
  intro X hX d e hd hde he ht x y hx hy
  have hc := h.composes hX
  have hl := hg X hX
  obtain ⟨w,hw,hw',ha⟩ := (rational_action_min hc hde x y _).mp le_rfl
  refine ⟨w,hw,hw',?_,ha⟩
  have hd' : X (rationalStep d e hde) (x,y) ≤ D := hl.upper_cost hK hα hd hde he ht hx hy
  have hb : (e:ℝ)-(d:ℝ) ≤ T := (sub_le_sub (by exact_mod_cast he) (by exact_mod_cast hd)).trans
    (le_abs_self _)
  intro i hi
  refine le_trans ?_ (le_max_right _ _)
  exact action_confinement (hl.restrict hd he) hK (abs_nonneg _) hb hi (by rwa [hw])
    (fun L hL => (ha L hL).trans hd')

theorem UniformWindows.modulus (h : UniformWindows A ρ C V)
    (a b : ℚ) (B : ℝ) (hα : 0 < α) (hε : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ X ∈ A, RationalModulus X a b α B η ε := by
  obtain ⟨H,hB,hH,hC⟩ := h.minima a b B hα
  obtain ⟨δ,hδ,hS⟩ := h.short a b H (show 0 < ε/8 by positivity)
  let r := min (α/4) (δ/3)
  have hr : 0 < r := by unfold r; positivity
  have hr' : 4*r ≤ α := by linarith only [show r ≤ α/4 from min_le_left _ _]
  have hr'' : 3*r ≤ δ := by linarith only [show r ≤ δ/3 from min_le_right _ _]
  let K := kineticSlope H r
  have hK : 0 ≤ K := kineticSlope_nonneg hH hr
  let η := min (r/2) (ε/4/(K+1))
  have hη : 0 < η := by unfold η; positivity
  have he : K*η ≤ ε/4 := by
    have hh := (le_div_iff₀ (by positivity : 0 < K+1)).mp
      (show η ≤ ε/4/(K+1) from min_le_right _ _)
    linarith only [hh,hη]
  refine ⟨η,hη,?_⟩
  intro X hX d e d' e' hd he' ht hd' he'' ht' x y p q hx hy hp hq h₃ h₄ hxp hyq
  have hh := rational_modulus_estimate (h.composes hX) (hC X hX) hB (hS X hX)
    hr hα hr' hr'' (show η ≤ r/2 from min_le_left _ _)
    _ _ _ _ hd he' ht hd' he'' ht' _ _ _ _ hx hy hp hq h₃ h₄ hxp hyq
  exact hh.trans (by change 2*(K*η+2*(ε/8)) ≤ ε; linarith only [he])

end FPP3
