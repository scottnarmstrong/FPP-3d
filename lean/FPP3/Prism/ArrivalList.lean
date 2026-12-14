module

public import FPP3.Prism.CrossingRecord
public import FPP3.Prism.PriceConcentration
public import FPP3.Prism.JointList
import Mathlib.Tactic.Linarith

/-!
# Appending the price to the list of likely positions

The number of possible prices per position depends only on the chosen
tail cutoff, the geometric slack for joining two pieces, and the mesh.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {M : ℕ} {y : Pt 2}
  {b W c u δ ε t T p J α : ℝ} {Γ : ℕ → RectifiableCurve (Pt 2)}
  {s : WhiteNoiseConfig (Pt 2) → ℕ} {G : Set (WhiteNoiseConfig (Pt 2))}

theorem arrival_list (hμ : IsWhiteNoise id μ)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, σ z ≤ b) (hb' : 0 ≤ b) (hc : 0 < c) (hu : 0 < u) (hε : 0 ≤ ε)
    (hm : Measurable s) (hxy : ∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y)
    (ht : 2 ≤ t) (ht' : t + 2 ≤ Pt.lon y)
    (hg : MeasurableSet G)
    (hG : ∀ ν ∈ G, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)) ∧
      Aligned (Γ (s ν)) W c δ ∧ (Γ (s ν)).length.toReal ≤ u * M ∧
      passageTime (convolutionDensity f σ ν) 0 y ≤ T)
    (hp : 0 ≤ p) (hα : 0 ≤ α)
    (hlow : μ.real {ν | passageTime (convolutionDensity f σ ν) 0 y ≤ T - J} ≤ p ^ 2)
    (hcap : ∀ τ : ℝ, |τ| = 1 → ∀ g, ∀ᵐ ν ∂μ, symbolMass μ (crossingInfo τ t 0)
      (fun ν => crossingCode M u t (Γ (s ν))) G g ν ≤ α) (S : Finset (Grid M)) (N : ℕ) :
    ∃ R : Finset (CrossingRecord M N),
      R.card ≤ S.card * (⌈(J + priceSlack b W c u ε + 1) / u⌉₊ + 1) ∧
      μ.real {ν ∈ G | recordCode M N u t (convolutionDensity f σ ν) (Γ (s ν)) ∉ R} ≤
        μ.real {ν ∈ G | crossingCode M u t (Γ (s ν)) ∉ S} + S.card * (2 * (α * p)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let D := fun ν => recordCode M N u t (convolutionDensity f σ ν) (Γ (s ν))
  refine joint_list (P := μ) (D := D) (G := G) S (fun g => ?_)
  obtain ⟨m, hm'⟩ := arrival_window hμ hs hσ hb hb' hc hu hε hm hxy ht ht' hg hG hp hα hlow
    g (fun τ hτ => hcap τ hτ g)
  obtain ⟨U, hU, hmem⟩ := price_ticks N hu (m - 1) (m + (J + priceSlack b W c u ε))
  rw [show (m + (J + priceSlack b W c u ε)) - (m - 1) = J + priceSlack b W c u ε + 1 by
    linarith] at hU
  refine ⟨U, hU, (measureReal_mono ?_).trans hm'⟩
  intro ν hν
  exact ⟨hν.1, fun h => hν.2 (hmem _ h)⟩

end FPP3
