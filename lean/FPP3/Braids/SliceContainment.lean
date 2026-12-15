module

public import FPP3.Braids.FailureSeries
public import FPP3.Braids.OriginTight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform compact containment of all rescaled slices in a duration window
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
open scoped NNReal
variable {α : ℕ → ℝ≥0} {ζ : ℝ≥0∞}

theorem slice_containment (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hζ : 0 < ζ) :
    ∃ S : Set BraidSlice, IsCompact S ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ {ω | recordSlice hf hσ hb L M j t u ω ∉ S} ≤ ζ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨α,hα,hα'⟩ := ENNReal.exists_pos_sum_of_countable hζ.ne' ℕ
  have hp (n) : (0:ℝ) < α n := by exact_mod_cast hα n
  obtain ⟨K,_,hk⟩ := origin_tight hμ hrad hf hσ ha hb hX h hc hd (hp 0)
  have he (n : ℕ) := record_spatial_modulus hμ hrad hf hσ ha hb hX h hc hd
    (by positivity : 0 < (n:ℝ)+1) (by positivity : 0 < 1/((n:ℝ)+1)) (hp (n+1))
  choose ρ hρ hl using he
  refine ⟨_,sliceFamily_compact K hρ,?_⟩
  intro j t u htu
  exact slice_family_failure (U := recordSlice hf hσ hb L M j t u)
    (hk j t u htu) (fun n => hl n j t u htu) hα'

end FPP3
