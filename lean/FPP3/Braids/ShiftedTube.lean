module

public import FPP3.Braids.ShiftedWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Gaussian upper bound on the loss of simultaneous clearance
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

theorem shifted_tube (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d → ∀ v : BraidSpace,
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ x y : BraidSpace, ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧
          ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) (convolutionDensity f σ ω)
            (recordPoint L M j t (x+v)) (recordPoint L M j u (y+v))} ≤
          ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := shifted_window hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs v H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u hs v
  have he := measure_ge_le_of_isOs hU zero_lt_one hC
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one,mul_div_cancel₀ _ hC.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨x,y,hx,hy,hC'⟩
  exact hk ω x y H hx hy hH hC'

end FPP3
