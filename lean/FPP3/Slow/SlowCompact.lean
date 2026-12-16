module

public import FPP3.Slow.SlowConfinementBounds
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RationalCompose
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence of compact minimizations and metric composition
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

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

theorem slowRecord_crossing_tolerance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ ∀ᶠ j in atTop, ∀ t u : ℝ, u-t ∈ Icc c d →
      μ.real {ω | ¬ HasCrossingBound (slowField f σ L M j ω) t u B H} ≤ δ := by
  obtain ⟨C,hC,hh⟩ := slowRecord_crossing_failure hμ hrad hf hσ ha hb hX h hc hd hB
  obtain ⟨H,hH,hH',he⟩ := crossing_tolerance hC hδ B
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  intro t u ht
  have hk := (hj t u ht H hH').trans (ENNReal.ofReal_le_ofReal he)
  exact (ENNReal.toReal_mono ENNReal.ofReal_ne_top hk).trans_eq (ENNReal.toReal_ofReal hδ.le)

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
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}

theorem slowRecord_compactSplit (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : SlowEnvelope μ (axialError f σ) M L) (hlm : l < m) (hmn : m < n)
    {ω : WhiteNoiseConfig (Pt 2)}
    (hC : HasCrossingBound (slowField f σ L M j ω) l n B H) :
    CompactSplit (slowRational hf hσ hb L M j ω) (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H := by
  have ha' : (l:ℝ) < m := by exact_mod_cast hlm
  have hb' : (m:ℝ) < n := by exact_mod_cast hmn
  intro x y hx hy
  exact ⟨(slowRecord_compose hf hσ ha hb h j ω l m n ha' hb' x y).1,
    hC m ⟨ha',hb'⟩ x y hx hy⟩

theorem slowRecord_compactSplit_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ ∀ᶠ j in atTop,
      μ.real {ω | ¬ CompactSplit (slowRational hf hσ hb L M j ω) (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H} ≤ δ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hl : (l:ℝ) < n := by exact_mod_cast hlm.trans hmn
  obtain ⟨H,hH,hh⟩ := slowRecord_crossing_tolerance hμ hrad hf hσ ha hb hX h
    (sub_pos.mpr hl) (sub_pos.mpr hl) hB hδ
  refine ⟨H,hH,?_⟩
  filter_upwards [hh] with j hj
  refine (measureReal_mono ?_).trans (hj l n ⟨le_rfl,le_rfl⟩)
  exact fun _ hω hg => hω (slowRecord_compactSplit hf hσ ha hb h hlm hmn hg)

theorem slow_limit_compactSplit_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ (ν : Measure RationalField).real {X | ¬ CompactSplit X (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H} ≤ δ := by
  obtain ⟨H,hH,hh⟩ := slowRecord_compactSplit_failure hμ hrad hf hσ ha hb hX h hlm hmn hB hδ
  exact ⟨H,hH,slow_rational_open_real hμ hf hσ ha hb hφ hν
    (closed_compactSplit _ _ _ B H).isOpen_compl hδ.le hh⟩

theorem slow_limit_compactSplit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∃ H, CompactSplit X (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H := by
  rw [ae_iff,← measureReal_eq_zero_iff]
  apply le_antisymm _ measureReal_nonneg
  apply le_of_forall_pos_le_add
  intro δ hδ
  rw [zero_add]
  obtain ⟨H,_,hh⟩ := slow_limit_compactSplit_failure hμ hrad hf hσ ha hb hX h hφ hν hlm hmn hB hδ
  refine (measureReal_mono ?_).trans hh
  exact fun _ hx hh' => hx ⟨H,hh'⟩

theorem slow_rational_compose (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X := by
  unfold RationalComposes
  refine ae_all_iff.mpr fun l => ae_all_iff.mpr fun m => ae_all_iff.mpr fun n =>
    ae_all_iff.mpr fun hlm => ae_all_iff.mpr fun hmn => ?_
  have hh (k : ℕ) := slow_limit_compactSplit hμ hrad hf hσ ha hb hX h hφ hν
    hlm hmn (by positivity : 0 < (k:ℝ)+1)
  filter_upwards [ae_all_iff.mpr hh] with X hX'
  intro x y
  obtain ⟨k,hk⟩ := exists_nat_ge (max ‖x‖ ‖y‖)
  obtain ⟨_,he⟩ := hX' k
  obtain ⟨hx,hy⟩ := max_le_iff.mp hk
  exact compactSplit_compose he (by linarith only [hx]) (by linarith only [hy])

end

end FPP3
