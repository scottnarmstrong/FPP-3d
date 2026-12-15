module

public import FPP3.Braids.OriginDistance
public import FPP3.Braids.CanonicalMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An origin tail bound on the asymptotic range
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {T D : ℝ}

theorem origin_late (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hδ : 0 < δ) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ |recordField f σ L M j ω t u 0 0| ≤ K} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨H,hH,hh⟩ := canonical_moments_pair hμ hrad hf hσ ha hb hX h hc hd zero_lt_one
  obtain ⟨T,_,_,he⟩ := crossing_tolerance zero_lt_one hδ 0
  rw [div_one] at he
  refine ⟨H+T^2,by positivity,?_⟩
  filter_upwards [hh] with j hj
  intro t u htu
  have ht := sub_pos.mp (hc.trans_le htu.1)
  have hq := recordScale_pos h.1 j (critical_length_pos h j)
  have hU := hj _ _ (recordPoint_axis_window h hc htu j)
  rw [one_mul] at hU
  have hu := measure_ge_le_of_isOs hU zero_lt_one hq (sq_nonneg T)
  rw [rpow_one] at hu
  refine (measureReal_mono ?_).trans ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hu).trans ?_)
  · intro ω hω
    have hz : H+T^2 < |recordField f σ L M j ω t u 0 0| := lt_of_not_ge hω
    rw [origin_value_eq h ht j ω,lt_div_iff₀ hq] at hz
    change recordScale M j (L j) * T^2 ≤
      |passageTime (convolutionDensity f σ ω) (recordPoint L M j t 0) (recordPoint L M j u 0) - dist (recordPoint L M j t 0) (recordPoint L M j u 0)| -
        H * recordScale M j (L j)
    linarith only [hz]
  · rwa [ENNReal.toReal_ofReal (by positivity)]

end FPP3
