module

public import FPP3.Prism.ConeCompare
public import FPP3.Prism.ConeObservation
public import FPP3.Prism.Typical
import Mathlib.Tactic.Linarith

/-!
# Decoding the crossing record and evaluating its restricted residual
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance IsotropicVariance.Paper Set Metric
open scoped Distributions

namespace FPP3

variable {M N : ℕ}

noncomputable def decodedPosition (u t : ℝ) (d : CrossingRecord M N) : Pt 2 :=
  gridCenter u t d.1

noncomputable def decodedPrice (u : ℝ) (d : CrossingRecord M N) : ℝ :=
  u * tickValue d.2

noncomputable def coneResidual (W c u t : ℝ) (d : CrossingRecord M N) (ρ : Pt 2 → ℝ) : ℝ :=
  conePrice W (coneSlope c) ρ (decodedPosition u t d) - decodedPrice u d

theorem decodedPosition_lon (u t : ℝ) (d : CrossingRecord M N) :
    Pt.lon (decodedPosition u t d) = t := rfl

variable {γ : RectifiableCurve (Pt 2)} {t W c α ε a b u : ℝ} {y : Pt 2} {ρ : Pt 2 → ℝ}

theorem decoded_record (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (ht : t ∈ Icc 0 (Pt.lon y)) (hu : 0 < u) (hm : Measurable ρ)
    (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N) :
    let d := recordCode M N u t ρ γ
    dist (crossingPoint Pt.lon γ t) (decodedPosition u t d) ≤ 2 * u ∧
    |arrival ρ γ t - decodedPrice u d| ≤ u := by
  intro d
  have hh := near_path_length hm ha hb hε hγ
  rw [h0, h1, dist_zero_left] at hh
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hz := arrival_bound (fun z => (hb z).2) hb' h0 h1 ht hh
  exact ⟨crossing_near_center h0 h1 ht hu (hh.trans hM),
    meshTick_error hu ((abs_of_nonneg hz.1).le.trans (hz.2.trans hN))⟩

theorem decoded_residual (hal : Aligned γ W c α) (hc : 0 < c) (hW : 1 ≤ W)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y) (ht : t ∈ Icc 0 (Pt.lon y))
    (hu : 0 < u) (hu' : u ≤ 1) (hm : Measurable ρ)
    (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b) (hε : 0 ≤ ε) (hγ : NearCurve ρ ε γ)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N) :
    let d := recordCode M N u t ρ γ
    (∃ U, ConePath W (coneSlope c) (decodedPosition u t d) U) ∧
    |coneResidual W c u t d ρ| ≤ ε + (2 * b + 1) * u := by
  intro d
  obtain ⟨hpos, hprice⟩ := decoded_record h0 h1 ht hu hm ha hb hε hγ hM hN
  have ht' : t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) := by rw [h0, h1]; exact ht
  exact cone_arrival_estimate hal hc hW h0 ht' (decodedPosition_lon u t d) hu' hpos hm
    (fun z => (hb z).2) (ha.le.trans ((hb 0).1.trans (hb 0).2)) hε hγ hprice

theorem coneResidual_observed {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (W c u t : ℝ) (d : CrossingRecord M N) :
    Measurable[crossingInfo 1 t 12] fun ν =>
      coneResidual W c u t d (convolutionDensity f σ ν) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := crossingInfo 1 t 12
  exact (conePrice_observed hs hc ha hb W (coneSlope c) (decodedPosition u t d)).sub_const _

end FPP3
