module

public import FPP3.Braids.OriginDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Deterministic control at the finitely many earlier records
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

theorem origin_early (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L) (hc : 0 < c) (htu : u-t ∈ Icc c d) (j : ℕ)
    (ω : WhiteNoiseConfig (Pt 2)) :
    |recordField f σ L M j ω t u 0 0| ≤ (b+1)*(d*L j) / recordScale M j (L j) := by
  have hb₀ := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have he := Infra.TimeConstant.passage_bounds (σ := convolutionDensity f σ ω) ha.le
    (fun _ => hb _) (recordPoint L M j t 0) (recordPoint L M j u 0)
  rw [Infra.TimeConstant.passage_eq_surface] at he
  have hh := IsotropicVariance.Paper.Proofs.Localization.abs_sub_dist_le
    ((mul_nonneg ha.le dist_nonneg).trans he.1) he.2 dist_nonneg
  rw [origin_value_eq h (sub_pos.mp (hc.trans_le htu.1))]
  exact div_le_div_of_nonneg_right
    (hh.trans (mul_le_mul_of_nonneg_left (recordPoint_axis_window h hc htu j).2 (by positivity)))
    (recordScale_pos h.1 j (critical_length_pos h j)).le

theorem origin_finite (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L) (hc : 0 < c) (d : ℝ) (N : ℕ) :
    ∃ K : ℝ, ∀ j < N, ∀ t u : ℝ, u-t ∈ Icc c d →
      ∀ ω, |recordField f σ L M j ω t u 0 0| ≤ K := by
  obtain ⟨K,hK⟩ := ((finite_lt_nat N).image (fun j => (b+1)*(d*L j) / recordScale M j (L j))).bddAbove
  exact ⟨K,fun j hj _ _ htu ω => (origin_early ha hb h hc htu j ω).trans
    (hK (mem_image_of_mem _ hj))⟩

end FPP3
