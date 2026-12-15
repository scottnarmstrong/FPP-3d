module

public import FPP3.Prism.PhysicalDrift
public import FPP3.Prism.ScaledPrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The same terminal path mark at every occurrence of a physical scale
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}

noncomputable def physicalPrefix (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (Γ : ℕ → RectifiableCurve (Pt 2))
    (sel : WhiteNoiseConfig (Pt 2) → ℕ) (G : Set (WhiteNoiseConfig (Pt 2))) (t W : ℝ)
    (m v : ℕ) :
    WhiteNoiseConfig (Pt 2) → BoxGrid M → ℝ :=
  scaledPrefix f σ U Γ sel G t (max W (physicalRadius m v))

theorem physicalPrefix_at (h : W ≤ blockRadius n m j k) :
    physicalPrefix f σ U Γ sel G t W m (physicalIndex n j k) =
      scaledPrefix f σ U Γ sel G t (blockRadius n m j k) := by
  rw [physicalPrefix,physicalRadius_at,max_eq_right h]

theorem physicalPrefix_bound (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (m : ℕ) :
    ∃ L, 0 ≤ L ∧ ∀ v w i, |physicalPrefix f σ U Γ sel G t W m v w i| ≤ L := by
  obtain ⟨L,hL,hb'⟩ := uniform_coordinate_bound (G := fun i w => scaledPrefix f σ U Γ sel G t 1 w i)
    (scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg 1)
  refine ⟨L,hL,fun v w i => ?_⟩
  have hh : 1 ≤ √(max W (physicalRadius m v)) := by
    exact one_le_sqrt.mpr (hW.trans (le_max_left _ _))
  have hi := hb' i w
  simp only [scaledPrefix,sqrt_one,div_one] at hi
  rw [physicalPrefix,scaledPrefix,abs_div,abs_of_nonneg (sqrt_nonneg _)]
  exact (div_le_self (abs_nonneg _) hh).trans hi

theorem physicalPrefix_block (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4) (m v : ℕ) (w : WhiteNoiseConfig (Pt 2)) :
    (∑ i ∈ physicalStrip (boxPoint l) t n β m v, physicalPrefix f σ U Γ sel G t W m v w i^2) ≤ 4*stripEnergy f a b c D 1 := by
  refine scaledPrefix_block hU hl hf hσ hD ha hb hc hW hε hε' ht hg (le_max_left _ _) (fun i hi => ?_) w
  have hh := physicalStrip_depth hβ hβ' hi
  linarith only [hh,le_max_right W (physicalRadius m v)]

end FPP3
