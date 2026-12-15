module

public import FPP3.Braids.RecordTube
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian confinement for all minimizing crossings in a fixed time pair
-/

@[expose] public section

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
variable {C : ℝ}

def HasCrossingBound (D : BraidCost) (t u B H : ℝ) : Prop :=
  ∀ s ∈ Ioo t u, ∀ x y, ‖x‖ ≤ B → ‖y‖ ≤ B →
    ∃ z, ‖z‖ ≤ H ∧ D t u x y = D t s x z + D s u z y

theorem record_confinement (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ∃ (s : ℝ) (x y z : BraidSpace), ‖x‖ ≤ B ∧ ‖y‖ ≤ B ∧
          recordField f σ L M j ω t u x y =
            recordField f σ L M j ω t s x z + recordField f σ L M j ω s u z y ∧
          H ≤ ‖z‖} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨C,hC,hh⟩ := record_tubes hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs H hH
  obtain ⟨U,hU,_,hk⟩ := hj t u hs
  have he := measure_ge_le_of_isOs hU zero_lt_one hC
    (by positivity : 0 ≤ H^2/C)
  rw [rpow_one,mul_div_cancel₀ _ hC.ne'] at he
  refine (measure_mono ?_).trans he
  rintro ω ⟨s,x,y,z,hx,hy,hz,hz'⟩
  exact (pow_le_pow_left₀ hH hz' 2).trans (hk ω s x y z hx hy hz)

theorem record_crossing_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ H : ℝ, 0 ≤ H →
        μ {ω | ¬ HasCrossingBound (recordField f σ L M j ω) t u B H} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  obtain ⟨C,hC,hh⟩ := record_confinement hμ hrad hf hσ ha hb hX h hc hd hB
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro t u hs H hH
  refine (measure_mono ?_).trans (hj t u hs H hH)
  intro ω hω
  by_contra he
  apply hω
  intro s hv x y hx hy
  obtain ⟨z,hz⟩ := (record_compose hf hσ ha hb h j ω t s u hv.1 hv.2 x y).2
  exact ⟨z,le_of_not_gt (fun hz' => he ⟨s,x,y,z,hx,hy,hz,hz'.le⟩),hz⟩

end FPP3
