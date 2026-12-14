module

public import FPP3.Prism.FreshResidual
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Lower-tail loss for a coupled fresh input

The two white noises may be dependent. The probability of failure
of the pointwise cut comparison enters once. The rest is controlled
by the ordinary passage-time variance.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Set Metric Real
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

theorem coupled_lower_tail {X Y : Ω → ℝ} (h : IdentDistrib X Y P P)
    (hX : MemLp X 2 P) (hY : MemLp Y 2 P) {D : ℝ} (hD : 0 < D) :
    P.real {ω | Y ω - X ω ≤ -(2 * D)} ≤ 2 * (variance X P / D ^ 2) := by
  let p := √(variance X P) / D
  have he : p ^ 2 = variance X P / D ^ 2 := by
    unfold p
    rw [div_pow, sq_sqrt (variance_nonneg _ _)]
  have hvar : variance X P ≤ p ^ 2 * D ^ 2 := by
    rw [he, div_mul_cancel₀ _ (sq_pos_of_pos hD).ne']
  have hu := (variance_window hX hD hvar).2
  have hl := (variance_window hY hD (h.variance_eq.ge.trans hvar)).1
  rw [← h.integral_eq] at hl
  rw [← he, two_mul (p ^ 2)]
  refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans (add_le_add hu hl))
  intro ω hω
  by_cases hh : X ω ≤ P[X] + D
  · exact Or.inr (show Y ω ≤ P[X] + D - 2 * D by
      change Y ω - X ω ≤ -(2 * D) at hω
      linarith)
  exact Or.inl hh

variable {W V : Ω → WhiteNoiseConfig (Pt 2)} {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b t H c α ε δ v Q u : ℝ} {M N : ℕ} {y : Pt 2}
  {Γ : Ω → RectifiableCurve (Pt 2)} {A : Set Ω}

theorem fresh_saturation (hW : IsWhiteNoise W P) (hV : IsWhiteNoise V P)
    (hs : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hc : 0 < c) (hH : 1 ≤ H)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hδ : 0 ≤ δ) (hQ : 0 < Q)
    (hM : (b * ‖y‖ + ε) / a ≤ u * M) (hN : b * ((b * ‖y‖ + ε) / a) ≤ u * N)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hA : ∀ ω ∈ A, (Γ ω).toFun 0 = 0 ∧ (Γ ω).toFun 1 = y ∧
      NearCurve (convolutionDensity f σ (W ω)) ε (Γ ω) ∧ Aligned (Γ ω) H c α)
    (h : ∀ ω ∈ A, ∀ x, Pt.lon x ≤ t + v →
      convolutionDensity f σ (V ω) x ≤ convolutionDensity f σ (W ω) x + δ)
    (h' : ∀ ω ∈ A, ∀ x, t + v < Pt.lon x →
      convolutionDensity f σ (V ω) x ≤ convolutionDensity f σ (W ω) x)
    (herr : ε + (2 * b + 1) * u + δ * max H (v / c) ≤ Q / 20) :
    P.real {ω | coneResidual H c u t
      (recordCode M N u t (convolutionDensity f σ (W ω)) (Γ ω))
      (convolutionDensity f σ (V ω)) < -Q / 4} ≤ P.real Aᶜ +
        2 * (variance (fun ω => passageTime (convolutionDensity f σ (W ω)) 0 y) P /
          (Q / 10) ^ 2) := by
  have hlo : ∀ z, 0 ≤ σ z ∧ σ z ≤ b := fun z => ⟨ha.le.trans (hb z).1, (hb z).2⟩
  have hm (ν) : Measurable (convolutionDensity f σ ν) :=
    (hσ.comp (Infra.Example.continuous_convolution f hs ν)).measurable
  have hh := coupled_lower_tail (passage_identDistrib hW hV hs hσ 0 y)
    (passage_memLp hW hs hσ hlo 0 y 2) (passage_memLp hV hs hσ hlo 0 y 2)
    (show 0 < Q / 10 by positivity)
  refine (measureReal_mono ?_).trans ((measureReal_union_le _ _).trans (add_le_add le_rfl hh))
  intro ω hω
  by_cases hω' : ω ∈ A
  · obtain ⟨h0, h1, hnear, hal⟩ := hA ω hω'
    have hcut := fresh_residual hal hc hH h0 h1 ht hu hu' (hm (W ω)) ha (fun _ => hb _)
      hε hnear hM hN (hm (V ω)) (fun _ => hlo _) hδ (h ω hω') (h' ω hω')
    refine Or.inr ?_
    simp only [mem_ofPred_eq] at hω ⊢
    linarith only [hcut, hω, herr]
  exact Or.inl hω'

end FPP3
