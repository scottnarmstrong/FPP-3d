module

public import FPP3.Slow.LongAlternative
public import FPP3.Slow.AxisRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The power records give the exact crossing normalization
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))} {a b d s t u n A C K D ρ χ α δ ε : ℝ}

noncomputable def axisParameters (Q : ℝ → ℝ) (ρ C : ℝ) (L : ℕ → ℝ) : SlowParameters :=
  (ρ,fun j => powerRatio Q ρ (L j),C)

theorem axisParameters_scale {Q : ℝ → ℝ} (ρ C : ℝ) {L : ℕ → ℝ} {j : ℕ} (hj : 1 ≤ L j) :
    slowScale (axisParameters Q ρ C L) j (L j) = Q (L j) :=
  powerRatio_mul Q ρ (zero_lt_one.trans_le hj)

theorem powerRatio_step {Q : ℝ → ℝ} (ht : 0 < t) (hu : 0 < u)
    (hh : powerRatio Q α (t*u) ≤ K * powerRatio Q α u) :
    Q (t*u) ≤ K*t^α*Q u := by
  have he := (div_le_iff₀ (Real.rpow_pos_of_pos (mul_pos ht hu) α)).mp hh
  refine he.trans_eq ?_
  rw [Real.mul_rpow ht.le hu.le,powerRatio]
  have hp := Real.rpow_pos_of_pos hu α
  field_simp

variable [IsProbabilityMeasure μ]

theorem axial_power_crossing (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hρ : 0 < ρ) (hr : PowerRecord (axisRadius μ f σ) ρ u)
    (hp : 1 < powerRatio (axisRadius μ f σ) ρ u) :
    FirstCrossing μ (axialError f σ) (powerRatio (axisRadius μ f σ) ρ u) ρ u := by
  have he := powerRatio_mul (axisRadius μ f σ) ρ (zero_lt_one.trans_le hr.1)
  have hc : 1 < axisRadius μ f σ u := by
    rw [← he]
    exact hp.trans_le (le_mul_of_one_le_right (zero_lt_one.trans hp).le (one_le_rpow hr.1 hρ.le))
  refine ⟨hr.1,by rw [he]; exact axisRadius_active hf hσ ha hb (zero_le_one.trans hr.1) hc,?_⟩
  intro t ht
  exact ((axisRadius_le_iff hf hσ ha hb (zero_le_one.trans ht.1)).mp (hr.upper ht)).2

theorem slow_records_of_peaks (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hC : 0 < C)
    (hbase : ∀ t : ℝ, 1 ≤ t → braidMoment μ (axialError f σ t) (C * √t) ≤ 2)
    {L : ℕ → ℝ} (hL : ∀ j, PowerRecord (axisRadius μ f σ) ρ (L j))
    (hA : ∀ j, 1 < powerRatio (axisRadius μ f σ) ρ (L j))
    (hB : ∀ j : ℕ, 2*C*((j:ℝ)+1) ≤ powerRatio (axisRadius μ f σ) ρ (L j)) :
    SlowRecords μ (axialError f σ) (axisParameters (axisRadius μ f σ) ρ C L) L := by
  refine ⟨⟨hρ,hr,hC,hB⟩,?_⟩
  intro j
  have hh := axial_power_crossing hf hσ ha hb hρ (hL j) (hA j)
  have h₁ := (hL j).1
  have hp := zero_lt_one.trans_le h₁
  refine ⟨hh,?_⟩
  rw [mul_assoc]
  exact braidMoment_scale_bound (measurable_axialError hf hσ ha hb _).aemeasurable
    (axialError_bound f ha hb hp.le) (by positivity : 0 < C * √(L j)) (hbase _ h₁) hh.2.1

theorem future_of_powerRatio (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    {L : ℕ → ℝ} (ρ C : ℝ) (ht : 1 ≤ t)
    (hL : ∀ j, 1 ≤ L j)
    (h : ∀ᶠ j in atTop, powerRatio (axisRadius μ f σ) α (t*L j) ≤
      2 * powerRatio (axisRadius μ f σ) α (L j)) :
    ∀ᶠ j in atTop, braidMoment μ (axialError f σ (t*L j))
      (2*t^α*slowScale (axisParameters (axisRadius μ f σ) ρ C L) j (L j)) ≤ 2 := by
  filter_upwards [h] with j hj
  have ht' := zero_lt_one.trans_le ht
  have hl := zero_lt_one.trans_le (hL j)
  rw [axisParameters_scale ρ C (hL j)]
  exact ((axisRadius_le_iff hf hσ ha hb (mul_pos ht' hl).le).mp
    (powerRatio_step ht' hl hj)).2

end FPP3
