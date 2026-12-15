module

public import FPP3.Braids.VectorSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Near minimizers agree modulo affine functions at any prescribed finite mesh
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}


def residualSpread (a b : ℚ) (G₀ : BraidPair → ℝ) (B D τ₀ κ : ℝ)
    {N : ℕ} (F : Fin N → ℚ) : Set RationalField :=
  ⋃ i, vectorSpread a b (endpointPrice a b G₀) (trackResidual a (F i) b) B D τ₀ κ

theorem residual_mesh (hB : 0 ≤ B) (hD : B < D) (hH : 0 < H)
    (N : ℕ) (hκ : 0 < κ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ ν : ProbabilityMeasure RationalField, PerturbationLaw ν →
      ∀ a b : ℚ, a < b → (b:ℝ)-a ≤ H → ∀ G₀ : BraidPair → ℝ, Continuous G₀ →
      ∀ F : Fin N → ℚ, (∀ i, F i ∈ Icc a b) →
      (ν : Measure RationalField).real (residualSpread a b G₀ B D τ₀ κ F) ≤ ε := by
  let d₀ := (D-B)/H
  let v := ε/(2*(N:ℝ)+1)
  have hd : 0 < d₀ := div_pos (sub_pos.mpr hD) hH
  have he : B+d₀*H ≤ D := by
    rw [show d₀ = (D-B)/H by rfl,div_mul_cancel₀ _ hH.ne']
    linarith
  have hv : 0 < v := by unfold v; positivity
  obtain ⟨τ₀,hτ,ht,ht'⟩ := tentError_small hB hH.le hd
    (show 0 < κ/2 by positivity) hv
  refine ⟨τ₀,hτ,?_⟩
  intro ν hν a b hab hh G₀ hg F hf
  have hp (i : Fin N) : (ν : Measure RationalField).real
      (vectorSpread a b (endpointPrice a b G₀) (trackResidual a (F i) b) B D τ₀ κ) ≤
      2*v := by
    rw [show κ = 2*(κ/2) by ring]
    exact vectorSpread_tail (by positivity) (fun _ hu =>
      (tent_perturbation hν hab (hf i) hu hg hB hh he hd (by positivity) hτ ht).trans ht')
  refine (finite_failure_union (Subset.refl _) hp).trans ?_
  rw [Fintype.card_fin]
  have hv' : (2*(N:ℝ)+1)*v = ε := by
    unfold v
    field_simp
  linarith

theorem residual_mesh_agreement {F : Fin N → ℚ}
    (hX : X ∉ residualSpread a b G₀ B D τ₀ κ F)
    (hw : NearPrice X a b (endpointPrice a b G₀) B D τ₀ w)
    (hz : NearPrice X a b (endpointPrice a b G₀) B D τ₀ w') (i : Fin N) :
    dist (trackResidual a (F i) b w) (trackResidual a (F i) b w') ≤ κ :=
  le_of_not_gt fun h => hX (mem_iUnion.mpr ⟨i,w,w',hw,hz,h⟩)

end FPP3
