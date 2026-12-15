module

public import FPP3.Braids.OriginDistance
public import FPP3.PassageLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The finite-record mean and the exact unit exponential normalization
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

theorem record_origin_zero (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) (t : ℝ) :
    recordField f σ L M j ω 0 t 0 0 = axialError f σ (t*L j) ω / recordScale M j (L j) := by
  rw [recordField,directedCost,braidPoint_axis,braidPoint_axis,zero_mul,zero_smul,sub_zero]
  rfl

theorem record_origin_mean (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) (ht : 0 < t) (j : ℕ) :
    0 ≤ ∫ ω, recordField f σ L M j ω 0 t 0 0 ∂μ := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have hl := critical_length_pos h j
  have ht' := mul_pos ht hl
  have he := hX.2 _ ht'.le
  have hm : Integrable (fun ω => passageTime (convolutionDensity f σ ω) 0 ((t*L j) • e₁)) μ :=
    (passage_memLp hμ hf hσ (fun z => ⟨ha.le.trans (hb z).1,(hb z).2⟩) _ _ 1).integrable le_rfl
  simp only [record_origin_zero,axialError]
  rw [integral_div,integral_sub hm (integrable_const _),integral_const,probReal_univ,one_smul]
  exact div_nonneg (sub_nonneg.mpr he) (recordScale_pos h.1 j hl).le

theorem record_origin_unit (h : CriticalRecords μ (axialError f σ) M L) (j : ℕ) :
    (∫ ω, exp (|recordField f σ L M j ω 0 1 0 0|) ∂μ) = 2 := by
  have hq := recordScale_pos h.1 j (critical_length_pos h j)
  simp only [record_origin_zero,one_mul,abs_div,abs_of_pos hq]
  exact (h.2 j).1.2.1

end FPP3
