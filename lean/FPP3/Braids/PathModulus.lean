module

public import FPP3.Braids.PathConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform square-root modulus for all paths of bounded action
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
variable {S : Set ℚ} {p₀ : ℚ → ℝ}

theorem budget_kinetic (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hp : FitsBudget X (fun i => (w i,p₀ i)) S) (hd : d ∈ S) (he : e ∈ S)
    (had : a ≤ d) (hde : d ≤ e) (heb : e ≤ b) (hd' : ‖w d‖ ≤ R) (he' : ‖w e‖ ≤ R) :
    kineticLink w d e ≤ p₀ e - p₀ d + K*(1+2*R) := by
  rcases hde.eq_or_lt with rfl | hde
  · have hR := (norm_nonneg _).trans hd'
    rw [kineticLink_self,sub_self,zero_add]
    positivity
  have hh := budget_link hp hd he hde.le
  rw [linkCost_strict _ _ hde] at hh
  unfold kineticLink
  linarith only [hh,h.lower had hde heb (w d) (w e),
    mul_le_mul_of_nonneg_left hd' hK,mul_le_mul_of_nonneg_left he' hK]

theorem budget_substep (h : LinearEnvelope X a b K) (hK : 0 ≤ K)
    (hp : FitsBudget X (fun i => (w i,p₀ i)) S) (hS : S ⊆ Icc a b)
    (ha : a ∈ S) (hb : b ∈ S) (hR : ∀ i ∈ S, ‖w i‖ ≤ R)
    (hD : p₀ b - p₀ a ≤ D) (hd : d ∈ S) (he : e ∈ S) (hde : d ≤ e) :
    kineticLink w d e ≤ |D| + 3*K*(1+2*R) := by
  have hl := (kineticLink_nonneg w (hS hd).1).trans
    (budget_kinetic h hK hp ha hd le_rfl (hS hd).1 (hS hd).2 (hR _ ha) (hR _ hd))
  have hr := (kineticLink_nonneg w (hS he).2).trans
    (budget_kinetic h hK hp he hb (hS he).1 (hS he).2 le_rfl (hR _ he) (hR _ hb))
  have hm := budget_kinetic h hK hp hd he (hS hd).1 hde (hS he).2 (hR _ hd) (hR _ he)
  linarith only [hl,hr,hm,hD,le_abs_self D]

theorem kineticLink_modulus (hde : d ≤ e) (h : kineticLink w d e ≤ Z) :
    dist (w d) (w e) ≤ √(2*Z)*√((e:ℝ)-(d:ℝ)) := by
  have ht : 0 ≤ (e:ℝ)-(d:ℝ) := sub_nonneg.mpr (by exact_mod_cast hde)
  have hc := (kineticLink_sq w hde le_rfl).trans
    (mul_le_mul_of_nonneg_right h (by positivity : 0 ≤ 2*((e:ℝ)-(d:ℝ))))
  have hZ := (kineticLink_nonneg w hde).trans h
  rw [← Real.sqrt_mul (by positivity : 0 ≤ 2*Z),Real.le_sqrt (by positivity) (by positivity)]
  linarith only [hc]

noncomputable def actionModulus (H K B D : ℝ) : ℝ :=
  √(2*(|D|+3*K*(1+2*confinementRadius H K B D)))

theorem action_modulus (h : LinearEnvelope X a b K)
    (hK : 0 ≤ K) (hH : 0 ≤ H) (hT : (b:ℝ)-(a:ℝ) ≤ H)
    (hS : S ⊆ Icc a b) (ha : a ∈ S) (hb : b ∈ S)
    (hx : ‖w a‖ ≤ B) (hw : ActionLe X w S a b D)
    (hd : d ∈ S) (he : e ∈ S) (hde : d ≤ e) :
    dist (w d) (w e) ≤ actionModulus H K B D * √((e:ℝ)-(d:ℝ)) := by
  obtain ⟨p,hp,hp'⟩ := (actionLe_iff_budget hS ha hb).mp hw
  have hR : ∀ i ∈ S, ‖w i‖ ≤ confinementRadius H K B D :=
    fun _ hi => budget_confinement h hK hH hT hp' ha hb hi (hS hi) hx hp
  exact kineticLink_modulus hde (budget_substep h hK hp' hS ha hb hR hp hd he hde)

end FPP3
