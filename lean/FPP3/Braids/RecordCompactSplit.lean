module

public import FPP3.Braids.ClosedSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A compactly witnessed split for the finite fields with high probability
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
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}

theorem record_compactSplit (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L) (hlm : l < m) (hmn : m < n)
    {ω : WhiteNoiseConfig (Pt 2)}
    (hC : HasCrossingBound (recordField f σ L M j ω) l n B H) :
    CompactSplit (recordRational hf hσ hb L M j ω) (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H := by
  have ha' : (l:ℝ) < m := by exact_mod_cast hlm
  have hb' : (m:ℝ) < n := by exact_mod_cast hmn
  intro x y hx hy
  exact ⟨(record_compose hf hσ ha hb h j ω l m n ha' hb' x y).1,
    hC m ⟨ha',hb'⟩ x y hx hy⟩

theorem record_compactSplit_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ ∀ᶠ j in atTop,
      μ.real {ω | ¬ CompactSplit (recordRational hf hσ hb L M j ω) (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hl : (l:ℝ) < n := by exact_mod_cast hlm.trans hmn
  obtain ⟨H,hH,hh⟩ := record_crossing_tolerance hμ hrad hf hσ ha hb hX h
    (sub_pos.mpr hl) (sub_pos.mpr hl) hB hδ
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  refine (measureReal_mono ?_).trans (hj l n ⟨le_rfl,le_rfl⟩)
  exact fun _ hω hg => hω (record_compactSplit hf hσ ha hb h hlm hmn hg)

end FPP3
