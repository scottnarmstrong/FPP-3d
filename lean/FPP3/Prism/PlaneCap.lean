module

public import FPP3.Prism.RetainList
public import FPP3.Prism.TailWindow
import Mathlib.Tactic.Linarith

/-!
# The cost of restricting one crossing

The same event retains the direction control, the passage-time cutoff
and the two conditional probability bounds.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

def cappedPosition (μ : Measure (WhiteNoiseConfig (Pt 2))) {M : ℕ}
    (Y : WhiteNoiseConfig (Pt 2) → Grid M)
    (F : Set (WhiteNoiseConfig (Pt 2))) (t v α : ℝ) : Prop :=
  ∀ τ : ℝ, |τ| = 1 → ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (crossingInfo τ t v) Y F g ν ≤ α

noncomputable def positionEnergy (μ : Measure (WhiteNoiseConfig (Pt 2))) {M : ℕ}
    (Y : WhiteNoiseConfig (Pt 2) → Grid M) (t v : ℝ) : ℝ :=
  collisionEnergy μ (crossingInfo 1 t v) Y univ +
    collisionEnergy μ (crossingInfo (-1) t v) Y univ

variable {μ : Measure (WhiteNoiseConfig (Pt 2))} [IsProbabilityMeasure μ]
  {M : ℕ} {Y : WhiteNoiseConfig (Pt 2) → Grid M}
  {F A : Set (WhiteNoiseConfig (Pt 2))} {t v w α p D : ℝ}

theorem cappedPosition_mono (hv : v ≤ w) (hF : MeasurableSet F) (hA : MeasurableSet A)
    (hFA : F ⊆ A) (hY : ∀ g, MeasurableSet {ν | Y ν = g})
    (hcap : cappedPosition μ Y A t w α) : cappedPosition μ Y F t v α := by
  intro τ hτ g
  exact eventMass_cap_mono (crossingInfo_mono τ t hv) (crossingInfo_le τ t w)
    (hF.inter (hY g)) (hA.inter (hY g)) (inter_subset_inter_left _ hFA) (hcap τ hτ g)

theorem crossing_cutoff (hA : MeasurableSet A) (hY : ∀ g, MeasurableSet {ν | Y ν = g})
    {T : WhiteNoiseConfig (Pt 2) → ℝ} (hm : Measurable T) (hT : MemLp T 2 μ)
    (hD : 0 < D) (hα : 0 < α) (hvar : variance T μ ≤ p ^ 2 * D ^ 2) (t v : ℝ) :
    ∃ F : Set (WhiteNoiseConfig (Pt 2)), MeasurableSet F ∧ F ⊆ A ∧
      (∀ ν ∈ F, T ν ≤ μ[T] + D) ∧ cappedPosition μ Y F t v α ∧
      μ.real Fᶜ ≤ μ.real Aᶜ + p ^ 2 + positionEnergy μ Y t v / α := by
  let G := A ∩ {ν | T ν ≤ μ[T] + D}
  have hG : MeasurableSet G := hA.inter (measurableSet_le hm measurable_const)
  obtain ⟨F, hF, hsub, hprob, hL, hR⟩ :=
    two_observation_cap (P := μ) (crossingInfo_le 1 t v) (crossingInfo_le (-1) t v) hY hG hα
  refine ⟨F, hF, hsub.trans inter_subset_left, (fun ν hν => (hsub hν).2), ?_, ?_⟩
  · intro τ hτ
    rcases (abs_eq zero_le_one).mp hτ with rfl|rfl
    · exact hL
    exact hR
  refine hprob.trans (add_le_add ?_ le_rfl)
  unfold G
  rw [compl_inter]
  exact (measureReal_union_le _ _).trans (add_le_add le_rfl (variance_window hT hD hvar).2)

end FPP3
