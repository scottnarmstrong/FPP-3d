module

public import FPP3.Prism.PriceSplice
public import FPP3.Prism.PriceWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Arrival prices at a prescribed position

Use the ordinary lower tail of the passage time to control the spread
of prices on a restricted position atom. The conditional cap on each
side pays once for passing to its observable superset.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs
open scoped Distributions

namespace FPP3

variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {M : ℕ} {y : Pt 2}
  {b W c u δ ε t T p J α : ℝ} {Γ : ℕ → RectifiableCurve (Pt 2)}
  {s : WhiteNoiseConfig (Pt 2) → ℕ} {G : Set (WhiteNoiseConfig (Pt 2))}

theorem arrival_bound {ρ : Pt 2 → ℝ} {γ : RectifiableCurve (Pt 2)} {H : ℝ}
    (hb : ∀ z, ρ z ≤ b) (hb' : 0 ≤ b) (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hK : γ.length.toReal ≤ H) :
    0 ≤ arrival ρ γ t ∧ arrival ρ γ t ≤ b * H := by
  refine ⟨ENNReal.toReal_nonneg, (Profiles.passageTime_le_mul_dist hb hb' _ _).trans ?_⟩
  rw [dist_zero_left]
  exact mul_le_mul_of_nonneg_left (crossing_point_bound h0 h1 ht hK) hb'

theorem arrival_window (hμ : IsWhiteNoise id μ)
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
    (g : Grid M)
    (hcap : ∀ τ : ℝ, |τ| = 1 → ∀ᵐ ν ∂μ, symbolMass μ (crossingInfo τ t 0)
      (fun ν => crossingCode M u t (Γ (s ν))) G g ν ≤ α) :
    ∃ m : ℝ, μ.real {ν ∈ G ∩ {ν | crossingCode M u t (Γ (s ν)) = g} |
      arrival (convolutionDensity f σ ν) (Γ (s ν)) t ∉
        Icc (m - 1) (m + (J + priceSlack b W c u ε))} ≤ 2 * (α * p) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  let E := G ∩ {ν | crossingCode M u t (Γ (s ν)) = g}
  have hE : MeasurableSet E := hg.inter (crossingCode_measurable hm Γ M u t g)
  refine price_window (B := b * (u * M)) (mul_nonneg hα hp) ?_ ?_
  · intro ν hν
    exact arrival_bound (fun _ => hb _) hb' (hxy (s ν)).1 (hxy _).2
      ⟨by linarith, by linarith⟩ (hG ν hν.1).2.2.1
  intro r
  let q := r + (J + priceSlack b W c u ε)
  obtain ⟨L, R, hL, hR, hle, hge, hj⟩ :=
    arrival_splice_events hs hσ hb hb' hc hu hε hxy ht ht' hG g r q
  let U := {ν | passageTime (convolutionDensity f σ ν) 0 y ≤ T - J}
  have hU : L ∩ R ⊆ U := by
    intro ν hν
    have hh := hj ν hν
    unfold q at hh
    exact hh.trans (by linarith)
  refine le_trans (independent_mass_product (crossingInfo_le 1 t 0) (crossingInfo_le (-1) t 0)
    (plane_halves_indep hμ t) hE hL hR (hcap 1 (by simp)) (hcap (-1) (by simp)) ?_ ?_ hU) ?_
  · intro ν hν
    exact ⟨hν.1, hle ν hν.1.1 hν.1.2 hν.2⟩
  · intro ν hν
    exact ⟨hν.1, hge ν hν.1.1 hν.1.2 hν.2⟩
  rw [mul_pow]
  exact mul_le_mul_of_nonneg_left hlow (sq_nonneg _)

end FPP3
