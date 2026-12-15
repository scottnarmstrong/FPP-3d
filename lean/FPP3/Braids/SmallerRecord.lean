module

public import FPP3.Braids.ExchangeBaseline
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting a smaller record with explicit bounds on time, price and distance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

def RecordLaw (ν : ProbabilityMeasure RationalField) (ρ : ℝ) : Prop :=
  ∃ (μ : ProbabilityMeasure RationalField) (i : RationalStep),
    MomentLimit μ ∧ NearRecord μ ρ i ∧ ν = scaleLaw μ ρ i

theorem RecordLaw.scaled (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) : ScaledModel ν ρ := by
  obtain ⟨μ,i,hμ,hi,rfl⟩ := hν
  exact scale_model_step hμ hr hi.1

theorem RecordLaw.spatial (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) :
    RationalSpatialIndependence ν := by
  obtain ⟨μ,i,hμ,hi,rfl⟩ := hν
  exact record_spatial hμ hr hi.1

theorem smaller_record (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (hβ : 1/2 < β) :
    ∃ c D γ : ℝ, 0 < c ∧ 0 < D ∧ 0 < γ ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ v : ℝ, 0 < v → v ≤ 1 →
      ∃ (u : ℚ) (hu : 0 < u) (W Q : ℝ), 0 < W ∧ 0 < Q ∧
        v^γ/D ≤ (u:ℝ) ∧ (u:ℝ) ≤ v ∧ c*(u:ℝ)^β ≤ Q ∧ Q ≤ 1 ∧ W^2 = (u:ℝ)*Q ∧
        RecordLaw (stretchLaw ν hu W Q) (ρ/2) := by
  let η := ρ/2
  have hη : 0 < η := half_pos hρ
  have he : η < ρ := half_lt_self hρ
  have hη' := he.le.trans hr
  have hβ' : 0 < β-η := by linarith
  have hr' : 0 < ρ-η := sub_pos.mpr he
  obtain ⟨C,hC,hc⟩ := gauge_ratio_power hη hη' hβ
  have hC' := zero_lt_one.trans_le hC
  refine ⟨1/(2*C),(4*C)^(ρ-η)⁻¹,(β-η)*(ρ-η)⁻¹,by positivity,by positivity,by positivity,?_⟩
  rintro _ ⟨ν,i,hν,hi,rfl⟩ v hv hv'
  obtain ⟨j,hj,hj',hu⟩ := subrecord_duration hν hr he (hc ν hν) hC hi hv hv'
  have ht := stepSize_pos i
  have ht' := hj'.trans (mul_le_of_le_one_left ht.le hv')
  have hf : 0 < (stepRatio i j : ℝ) := by exact_mod_cast stepRatio_pos i j
  have hg := gaugeChange_pos hν hr hη' hi.1 hj.1
  have hw := mul_pos hf hg
  refine ⟨stepRatio i j,stepRatio_pos i j,_,_,Real.sqrt_pos.mpr hw,hg,?_,?_,?_,
    gaugeChange_le_one hν hρ hr he.le hi.1 ht',Real.sq_sqrt hw.le,ν,j,hν,hj,
    scaleLaw_comp hν hr hη' hi.1 hj.1⟩
  · rw [stepRatio_real]
    rw [Real.div_rpow (by positivity) (by positivity),← Real.rpow_mul hv.le] at hu
    exact hu
  · rw [stepRatio_real]
    exact (div_le_iff₀ ht).mpr hj'
  have hh := subrecord_cost hν hr he.le hC (hc ν hν) hi ht' zero_lt_one
  linarith only [hh]

end FPP3
