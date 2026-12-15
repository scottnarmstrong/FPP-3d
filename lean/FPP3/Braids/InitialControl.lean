module

public import FPP3.Braids.InitialSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common high-probability event for every nearby center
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


def InitialControl (X : RationalField) (α h R δ : ℝ) : Prop :=
  ∀ p : BraidSpace, ‖p‖ ≤ R → ∀ w, FreeNear X (meshSteepness α h) p 1 w →
    dist (w 0) p < δ ∧
    ∀ u ∈ Icc (0:ℚ) 1, (u:ℝ) ≤ h → dist (w u) p < 2*δ

theorem FreeNear.mono (hw : FreeNear X ℓ p τ₀ w) (he : τ₀ ≤ t) :
    FreeNear X ℓ p t w := by
  obtain ⟨c,hc,hh⟩ := hw
  exact ⟨c,hc,fun z d hd => (hh z d hd).trans (add_le_add le_rfl he)⟩

theorem initial_control (hν : InterpolatedLimit ν) (hα : 2 < α) (hR : 0 ≤ R) (hδ : 0 < δ) :
    MeshNegligible fun h => (ν : Measure RationalField).real
      {X | ¬InitialControl X α h R δ} := by
  obtain ⟨K,hK,hh⟩ := hν.mesh_budget
  refine hh.mono ?_
  have hα' : 0 < α := by linarith
  filter_upwards [priceBarrier_eventually hK hR hα hδ,freeControl_mesh hK hR hδ,
    (meshSteepness_tendsto hα').eventually (eventually_ge_atTop (1:ℝ))] with h he hm hℓ
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1.1] with X hX
  intro hn hu
  refine hn (fun p hp w hw => ?_)
  have hk := one_le_meshBudget hK h
  exact ⟨hw.initial_near hX hu hk hℓ hp le_rfl hδ he,
    fun _ hi => hw.initial_step hX hu hk hℓ hp le_rfl hδ he hm hi⟩

theorem InitialControl.separation (hc : InitialControl X α H R δ)
    (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R)
    (hw : FreeNear X (meshSteepness α H) p 1 w)
    (hw' : FreeNear X (meshSteepness α H) q 1 w')
    (hu : u ∈ Icc (0:ℚ) 1) (ht : (u:ℝ) ≤ H) (hv : a ∈ Icc (0:ℚ) 1) (ht' : (a:ℝ) ≤ H) :
    dist p q - 4*δ < dist (w u) (w' a) := by
  have ha := (hc p hp w hw).2 u hu ht
  have hb := (hc q hq w' hw').2 a hv ht'
  rw [dist_comm] at ha
  linarith only [ha,hb,dist_triangle p (w u) q,dist_triangle (w u) (w' a) q]

end FPP3
