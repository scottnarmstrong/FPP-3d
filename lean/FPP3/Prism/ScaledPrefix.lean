module

public import FPP3.Prism.ScaledContact
public import FPP3.Prism.RegretAt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalizing path marks on a physical block
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {J : Finset (BoxGrid M)} {y : Pt 2}

noncomputable def scaledPrefix (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (Γ : ℕ → RectifiableCurve (Pt 2))
    (sel : WhiteNoiseConfig (Pt 2) → ℕ) (G : Set (WhiteNoiseConfig (Pt 2))) (t R : ℝ)
    (ν : WhiteNoiseConfig (Pt 2)) (i : BoxGrid M) : ℝ :=
  prefixGradient f σ U Γ sel G t ν i / √R

theorem measurable_scaledPrefix (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ) (hsel : Measurable sel) (hG : MeasurableSet G)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (Γ : ℕ → RectifiableCurve (Pt 2)) (t R : ℝ) :
    Measurable (scaledPrefix f σ U Γ sel G t R) := by
  have hh := measurable_prefixGradient hf hσ hsel hG U Γ t
  exact Measurable.of_eval fun i => ((measurable_pi_apply i).comp hh).div_const _

theorem scaledPrefix_bound (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (R : ℝ) (i : BoxGrid M) :
    ∃ B, ∀ ν, |scaledPrefix f σ U Γ sel G t R ν i| ≤ B := by
  have he (ν) (hν : ν ∈ G) :
      let γ := Γ (sel ν)
      t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) ∧
      NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α := by
    obtain ⟨h0,h1,hn,hal⟩ := hg ν hν
    exact ⟨by rw [h0,h1]; exact ht,hn,hal⟩
  obtain ⟨B,hB⟩ := prefixGradient_bounded hf hσ ha hb (fun z => (hD z).1)
    (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) hc hW hε hε' he i
  exact ⟨B/|√R|,fun ν => by rw [scaledPrefix,abs_div]; exact
    div_le_div_of_nonneg_right (hB ν) (abs_nonneg _)⟩

theorem scaledPrefix_block (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hR : W ≤ R) (hj : ∀ i ∈ J, t - 4*R ≤ Pt.lon (boxPoint l i))
    (ν : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ J, scaledPrefix f σ U Γ sel G t R ν i^2) ≤ 4*stripEnergy f a b c D 1 := by
  have he (ν) (hν : ν ∈ G) :
      let γ := Γ (sel ν)
      t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) ∧
      NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α := by
    obtain ⟨h0,h1,hn,hal⟩ := hg ν hν
    exact ⟨by rw [h0,h1]; exact ht,hn,hal⟩
  have hr := zero_lt_one.trans_le (hW.trans hR)
  have hh : (∑ i ∈ J, prefixGradient f σ U Γ sel G t ν i^2) ≤ stripEnergy f a b c D (4*R) :=
    prefix_gradient_upper hf hσ ha hb (fun z => (hD z).1)
      (cellFamily_orthogonal hU) (cellFamily_support_one hU hl) hj hc hW
      (by linarith only [hW,hR]) hε hε' he ν
  simp only [scaledPrefix,div_pow,sq_sqrt hr.le,← Finset.sum_div]
  rw [div_le_iff₀ hr]
  rwa [stripEnergy_four] at hh

end FPP3
