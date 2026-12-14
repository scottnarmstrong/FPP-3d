module

public import FPP3.Prism.RecordBridgeMark
public import FPP3.Prism.StripEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Regional conditional slopes of the chosen path
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))} {a b c α W D ε u : ℝ}

theorem prefixGradient_bounded (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hd : ∀ z, |deriv σ z| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hc : 0 < c) (hW : 1 ≤ W) (hε : 0 ≤ ε) (he : ε ≤ 1)
    (hG : ∀ ν ∈ G, let γ := Γ (sel ν)
      t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) ∧
      NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (i : ι) : ∃ M, ∀ x, |prefixGradient f σ U Γ sel G t x i| ≤ M := by
  let R := max W (t - Pt.lon (C i))
  refine ⟨√(stripEnergy f a b c D R),fun x => ?_⟩
  have hh : ∀ j ∈ ({i}:Finset ι), t - R ≤ Pt.lon (C j) := by
    intro j hj
    rw [Finset.mem_singleton.mp hj]
    linarith only [show t-Pt.lon (C i) ≤ R from le_max_right _ _]
  have hi := prefix_gradient_upper hf hσ ha hb hd hU hu hh hc hW
    (le_max_left _ _) hε he hG x
  rw [Finset.sum_singleton] at hi
  rw [← sqrt_sq_eq_abs]
  exact sqrt_le_sqrt hi

theorem prefixMark_block (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : ContDiff ℝ 2 σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hd : ∀ z, |deriv σ z| ≤ D)
    (hU : OrthoTests U) (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hc : 0 < c) (hW : 1 ≤ W) (hε : 0 ≤ ε) (he : ε ≤ 1)
    (hG : ∀ ν ∈ G, let γ := Γ (sel ν)
      t ∈ Icc (Pt.lon (γ.toFun 0)) (Pt.lon (γ.toFun 1)) ∧
      NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hr : W ≤ u) (hJ : ∀ i ∈ J, t - u ≤ Pt.lon (C i))
    (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ J, recordBridgeMark μ S Y d U C A p (prefixGradient f σ U Γ sel G t) w i^2) ≤ stripEnergy f a b c D u :=
  recordBridgeMark_block
    (stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc
      (zero_le_one.trans (hW.trans hr)))
    (prefix_gradient_upper hf hσ ha hb hd hU hu hJ hc hW hr hε he hG) w

end FPP3
