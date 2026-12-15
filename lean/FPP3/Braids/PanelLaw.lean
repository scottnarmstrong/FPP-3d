module

public import FPP3.Braids.AffineObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coupled fields with prescribed shifts on a finite family of slabs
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


theorem affinePanel_law (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (hi : RationalIndependent ν)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α₀ i) (β₀ i))) (v w : I → BraidSpace) :
    (ν : Measure RationalField).map (affinePanel α₀ β₀ v w) =
      (ν : Measure RationalField).map (panel α₀ β₀) := by
  let G (i : I) := restrictRational (α₀ i) (β₀ i) ∘ affineRational (v i) (w i)
  have hm (i : I) : Measurable (G i) := (restrictRational_continuous _ _).measurable.comp
    (affineRational_preserves ht hs _ _).measurable
  have hh := hi I α₀ β₀ hd
  have he : iIndepFun G (ν : Measure RationalField) := by
    have hg : (fun i => G i ∘ restrictRational (α₀ i) (β₀ i)) = G := by
      funext i X
      exact affineRational_restriction X _ _ _ _
    exact hg ▸ hh.comp G hm
  refine (he.map_fun_eq_pi_map (fun i => (hm i).aemeasurable)).trans
    (Eq.trans ?_ (hh.map_fun_eq_pi_map
      (fun i => (restrictRational_continuous _ _).measurable.aemeasurable)).symm)
  congr 1
  funext i
  unfold G
  rw [← Measure.map_map (restrictRational_continuous _ _).measurable
    (affineRational_preserves ht hs _ _).measurable,(affineRational_preserves ht hs _ _).map_eq]

theorem affinePanel_coupling (hν : PerturbationLaw ν)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α₀ i) (β₀ i))) (v w : I → BraidSpace) :
    ∃ R : Measure (RationalField × RationalField),
      MeasurePreserving Prod.fst R (ν : Measure RationalField) ∧
      MeasurePreserving Prod.snd R (ν : Measure RationalField) ∧
      ∀ᵐ z ∂R, ∀ i, restrictRational (α₀ i) (β₀ i) (affineRational (v i) (w i) z.1) =
        restrictRational (α₀ i) (β₀ i) z.2 := by
  obtain ⟨_,ht,hs,hi⟩ := hν
  obtain ⟨R,hr,hr',hh⟩ := projected_coupling
    (affinePanel_measurable ht hs α₀ β₀ v w) (panel_measurable _ _)
    (affinePanel_law ht hs hi hd v w)
  exact ⟨R,hr,hr',hh.mono fun _ he => congrFun he⟩

end FPP3
