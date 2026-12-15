module

public import FPP3.Braids.TubeClearance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform clearance budgets for every translated frame
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem shifted_window (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d → ∀ v : BraidSpace,
      ∃ U : WhiteNoiseConfig (Pt 2) → ℝ, IsOs μ 1 C U ∧ (∀ ω, 0 ≤ U ω) ∧
        ∀ ω x y H, ‖x‖ ≤ B → ‖y‖ ≤ B → 0 ≤ H →
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v)) →
          H^2 ≤ U ω := by
  obtain ⟨C,hC,hh⟩ := canonical_tubes hμ hrad hf hσ ha hb hX h hd
    (by positivity : 0 < √2 * B * max 1 (1/c))
  refine ⟨d * (C * max 1 d),by positivity,?_⟩
  filter_upwards [hh c hc] with j hj
  intro t u hs v
  have hn := window_length h hc hs j
  have hl := critical_length_pos h j
  have hw := recordWidth_pos h.1 j hl
  have hq := recordScale_pos h.1 j hl
  let g := physicalShift L M j t v
  let I := fiberBox (recordPoint L M j t v) (B*recordWidth M j (L j))
  let J := fiberBox (recordPoint L M j u v) (B*recordWidth M j (L j))
  have hI : IsRectBox I (g 0) := by
    rw [show g 0 = recordPoint L M j t v from physicalShift_start _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  have hJ : IsRectBox J (g (((u-t)*L j) • e₁)) := by
    rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u v from physicalShift_end _ _ _ _ _ _]
    exact fiberBox_rect _ (mul_pos hB hw).le
  obtain ⟨U,hU,hU',hk⟩ := hj _ _ g I J hn.2 le_rfl (by linarith only [hn.1]) hI hJ
    (by rw [show g 0 = recordPoint L M j t v from physicalShift_start _ _ _ _ _]
        exact fun _ hv => window_radius h hc hs j hB hv)
    (by rw [show g (((u-t)*L j) • e₁) = recordPoint L M j u v from physicalShift_end _ _ _ _ _ _]
        exact fun _ hv => window_radius h hc hs j hB hv)
  refine ⟨_,window_tube_budget h hc hs hC hU,
    (fun ω => mul_nonneg (div_pos hd hq).le (hU' ω)),?_⟩
  intro ω x y H hx hy hH hC'
  have hx' : recordPoint L M j t (x+v) ∈ I :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hx)
  have hy' : recordPoint L M j u (y+v) ∈ J :=
    braidPoint_fiberBox hw.le _ _ (by simpa using hy)
  exact loss_of_clearance h hc hs (hU' ω) hH (hk ω _ hx' _ hy') hC'

end FPP3
