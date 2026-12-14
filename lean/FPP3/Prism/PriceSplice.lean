module

public import FPP3.Prism.SpliceEvent
import Mathlib.Tactic.Linarith

/-!
# Low and high arrival prices force a fast crossing

For each label and two price thresholds we construct one observable
event on either side of the plane. If both events occur in the same
medium then the full passage time is small. Neither event requires the
observer to identify the selected path.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

/-- Two local cuts, the connecting segment and the near-minimizer tolerances. -/
noncomputable def priceSlack (b W c u ε : ℝ) : ℝ := 4 * b * (max W (2 / c) + u) + 3 * ε

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {M : ℕ} {y : Pt 2}
  {b W c u α ε t T : ℝ} {Γ : ℕ → RectifiableCurve (Pt 2)}
  {s : WhiteNoiseConfig (Pt 2) → ℕ} {G : Set (WhiteNoiseConfig (Pt 2))}

theorem arrival_splice_events (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, σ z ≤ b) (hb' : 0 ≤ b) (hc : 0 < c) (hu : 0 < u) (hε : 0 ≤ ε)
    (hxy : ∀ k, (Γ k).toFun 0 = 0 ∧ (Γ k).toFun 1 = y)
    (ht : 2 ≤ t) (ht' : t + 2 ≤ Pt.lon y)
    (hG : ∀ ν ∈ G, NearCurve (convolutionDensity f σ ν) ε (Γ (s ν)) ∧
      Aligned (Γ (s ν)) W c α ∧ (Γ (s ν)).length.toReal ≤ u * M ∧
      passageTime (convolutionDensity f σ ν) 0 y ≤ T)
    (g : Grid M) (l h : ℝ) :
    ∃ L R : Set (WhiteNoiseConfig (Pt 2)),
      MeasurableSet[crossingInfo 1 t 0] L ∧ MeasurableSet[crossingInfo (-1) t 0] R ∧
      (∀ ν ∈ G, crossingCode M u t (Γ (s ν)) = g →
        arrival (convolutionDensity f σ ν) (Γ (s ν)) t ≤ l → ν ∈ L) ∧
      (∀ ν ∈ G, crossingCode M u t (Γ (s ν)) = g →
        h ≤ arrival (convolutionDensity f σ ν) (Γ (s ν)) t → ν ∈ R) ∧
      ∀ ν ∈ L ∩ R, passageTime (convolutionDensity f σ ν) 0 y ≤
        T + l - h + priceSlack b W c u ε := by
  choose U V hU hV hUL hVR hcuts using fun k => price_cuts (hxy k).1 (hxy k).2 ht ht'
  let p := gridCenter u t g
  let D := max W (2 / c)
  let L := cheapPieces f σ U 1 p (D + 2 * u) (l + b * D + ε)
  let R := cheapPieces f σ V 0 p (D + 2 * u) (T - h + b * D + 2 * ε)
  have hc' (ν) : Measurable (convolutionDensity f σ ν) :=
    (hσ.comp (Infra.Example.continuous_convolution f hs ν)).measurable
  have ht'' : t ∈ Icc 0 (Pt.lon y) := ⟨by linarith, by linarith⟩
  have hnear (ν) (hν : ν ∈ G) (hg : crossingCode M u t (Γ (s ν)) = g) :
      dist (crossingPoint Pt.lon (Γ (s ν)) t) p ≤ 2 * u := by
    have hh := crossing_near_center (hxy (s ν)).1 (hxy _).2 ht'' hu (hG ν hν).2.2.1
    rw [hg] at hh
    exact hh
  refine ⟨L, R, ?_, ?_, ?_, ?_, ?_⟩
  · rw [crossingInfo, one_mul, add_zero]
    exact cheapPieces_regional hs hσ hUL _ _ _ _
  · rw [crossingInfo, neg_one_mul, add_zero]
    exact cheapPieces_regional hs hσ hVR _ _ _ _
  · intro ν hν hg hl
    obtain ⟨hγ, hal, _, _⟩ := hG ν hν
    obtain ⟨h₁, _, h₃, _⟩ := hcuts (s ν) (hc' ν) (fun _ => hb _) hb' hc hε hγ hal
    exact ⟨s ν, (dist_triangle _ _ _).trans (add_le_add h₁ (hnear ν hν hg)),
      h₃.trans (add_le_add (add_le_add hl le_rfl) le_rfl)⟩
  · intro ν hν hg hh
    obtain ⟨hγ, hal, _, hT⟩ := hG ν hν
    obtain ⟨_, h₂, _, h₄⟩ := hcuts (s ν) (hc' ν) (fun _ => hb _) hb' hc hε hγ hal
    exact ⟨s ν, (dist_triangle _ _ _).trans (add_le_add h₂ (hnear ν hν hg)),
      h₄.trans (add_le_add (add_le_add (sub_le_sub hT hh) le_rfl) le_rfl)⟩
  intro ν hν
  have hh := cheapPieces_join hs hσ hb hb' hU hV hν.1 hν.2
  unfold priceSlack
  unfold D at hh
  linarith only [hh]

end FPP3
