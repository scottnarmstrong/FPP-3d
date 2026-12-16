module

public import FPP3.Slow.SlowEndpoint
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowIntegrability
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RationalTimeLimit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time continuity and compact containment in space
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}

theorem slow_rational_time_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalTimeContinuous ν := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  intro s t hst τ υ hs ht x y
  have he : (s:ℝ) < t := by exact_mod_cast hst
  obtain ⟨c,d,B,hc,hd,hB,hcd,hxB,hyB,hw⟩ :=
    moving_window he hs ht (tendsto_const_nhds (x := x)) (tendsto_const_nhds (x := y))
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨η,hη,hh⟩ := slowRecord_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB
    (half_pos hε) (half_pos hδ)
  filter_upwards [hw,Metric.tendsto_nhds.mp hs _ hη,Metric.tendsto_nhds.mp ht _ hη]
    with n hn hs' ht'
  have hn' : τ n < υ n := by exact_mod_cast sub_pos.mp (hc.trans_le hn.1.1)
  have ho : IsOpen {X | ε/2 < |rationalCost X (τ n) (υ n) x y - rationalCost X s t x y|} :=
    isOpen_lt continuous_const
      (((rationalCost_continuous hn' x y).sub (rationalCost_continuous hst x y)).abs)
  rw [Real.dist_eq,sub_zero,abs_of_nonneg measureReal_nonneg]
  refine lt_of_le_of_lt (le_trans (measureReal_mono ?_)
    (slow_rational_open_real hμ hf hσ ha hb hφ hν ho (half_pos hδ).le ?_)) (half_lt_self hδ)
  · intro X hX
    rw [Set.mem_ofPred_eq,Real.norm_eq_abs] at hX
    exact (half_lt_self hε).trans_le hX
  rw [Real.dist_eq] at hs' ht'
  refine Eventually.of_forall fun j => (measureReal_mono ?_).trans
    (hh j _ _ _ _ hn.1 hcd hs'.le ht'.le)
  intro ω hω h₀
  simp only [Set.mem_ofPred_eq,rationalCost_apply _ hn',rationalCost_apply _ hst,
    slowRational_apply] at hω
  exact hω.not_ge (h₀ x y x y hxB hyB hxB hyB (by simpa using hη.le) (by simpa using hη.le))

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}

theorem slowRecord_spatial_modulus (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hε : 0 < ε) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ HasSpatialModulus (spatialSlice (slowField f σ L M j ω) t u) B η ε} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨η,hη,hh⟩ := slowRecord_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB hε hδ
  refine ⟨η,hη,?_⟩
  intro j t u htu
  have he (v : ℝ) : |v-v| ≤ η := by rw [sub_self,abs_zero]; exact hη.le
  refine (measureReal_mono ?_).trans (hh j t u t u htu htu (he t) (he u))
  exact fun _ hω hg => hω (spatial_modulus_of_endpoint hg)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_slice_containment (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hζ : 0 < ζ) :
    ∃ S : Set BraidSlice, IsCompact S ∧ ∀ j : ℕ, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ {ω | slowSlice hf hσ hb L M j t u ω ∉ S} ≤ ζ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨α,hα,hα'⟩ := ENNReal.exists_pos_sum_of_countable hζ.ne' ℕ
  have hp (n) : (0:ℝ) < α n := by exact_mod_cast hα n
  obtain ⟨K,_,hk⟩ := slow_origin_tight hμ hrad hf hσ ha hb hX h hc hd (hp 0)
  have he (n : ℕ) := slowRecord_spatial_modulus hμ hrad hf hσ ha hb hX h hc hd
    (by positivity : 0 < (n:ℝ)+1) (by positivity : 0 < 1/((n:ℝ)+1)) (hp (n+1))
  choose ρ hρ hl using he
  refine ⟨_,sliceFamily_compact K hρ,?_⟩
  intro j t u htu
  exact slice_family_failure (U := slowSlice hf hσ hb L M j t u)
    (hk j t u htu) (fun n => hl n j t u htu) hα'

end

end FPP3
