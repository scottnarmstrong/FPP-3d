module

public import FPP3.Braids.RecordCompactSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The rational-time limit retains compactly attained composition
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

theorem limit_compactSplit_failure (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) (hδ : 0 < δ) :
    ∃ H : ℝ, B ≤ H ∧ (ν : Measure RationalField).real {X | ¬ CompactSplit X (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H} ≤ δ := by
  obtain ⟨H,hH,hh⟩ := record_compactSplit_failure hμ hrad hf hσ ha hb hX h hlm hmn hB hδ
  exact ⟨H,hH,rational_open_real hμ hf hσ ha hb hφ hν
    (closed_compactSplit _ _ _ B H).isOpen_compl hδ.le hh⟩

theorem limit_compactSplit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hlm : l < m) (hmn : m < n) (hB : 0 < B) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∃ H, CompactSplit X (rationalStep l n (hlm.trans hmn)) (rationalStep l m hlm) (rationalStep m n hmn) B H := by
  rw [ae_iff,← measureReal_eq_zero_iff]
  apply le_antisymm _ measureReal_nonneg
  apply le_of_forall_pos_le_add
  intro δ hδ
  rw [zero_add]
  obtain ⟨H,_,hh⟩ := limit_compactSplit_failure hμ hrad hf hσ ha hb hX h hφ hν hlm hmn hB hδ
  refine (measureReal_mono ?_).trans hh
  exact fun _ hx hh' => hx ⟨H,hh'⟩

end FPP3
