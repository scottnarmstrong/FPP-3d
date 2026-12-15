module

public import FPP3.Braids.ExchangeIndex
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a record from a polynomial range of indices
-/

public section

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
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {f g : ℝ → ℝ}

theorem indexed_record (hρ : 0 < ρ) (hr : ρ ≤ 1/3) :
    ∃ c D γ : ℝ, 0 < c ∧ 0 < D ∧ 0 < γ ∧
      ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ s : ℝ, 1 ≤ s →
      ∃ (u : ℚ) (hu : 0 < u) (W Q : ℝ), 0 < W ∧ 0 < Q ∧
        s ≤ exchangeIndex u ∧ exchangeIndex u ≤ D*(s^3)^γ ∧ (u:ℝ) ≤ 1 ∧
        c*(u:ℝ)^((2:ℝ)/3) ≤ Q ∧ W^2 = (u:ℝ)*Q ∧
        RecordLaw (stretchLaw ν hu W Q) (ρ/2) := by
  obtain ⟨c,D,γ,hc,hD,hγ,hh⟩ := smaller_record hρ hr (by norm_num : (1:ℝ)/2 < 2/3)
  refine ⟨c,D,γ,hc,hD,hγ,?_⟩
  intro ν hν s hs
  have hs' := zero_lt_one.trans_le hs
  have he : 1/s^3 ≤ 1 := one_div_le_one_div_of_le zero_lt_one (one_le_pow₀ hs) |>.trans_eq
    (div_one _)
  obtain ⟨u,hu,W,Q,hW,hQ,hl,hr',hh',_,hU,h⟩ := hh ν hν _ (by positivity) he
  have hk := exchangeIndex_lower hu hs' hr'
  exact ⟨u,hu,W,Q,hW,hQ,hk,exchangeIndex_upper hu (hs.trans hk) hs' hD hl,
    hr'.trans he,hh',hU,h⟩

theorem indexed_width (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) (hC : 0 < C)
    (hQ : C*(u:ℝ)^((2:ℝ)/3) ≤ Q) (hW : 0 < W) (hU : W^2 = (u:ℝ)*Q) :
    √C*(u:ℝ) ≤ W := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  have he : (u:ℝ) ≤ (u:ℝ)^((2:ℝ)/3) := by
    exact (Real.rpow_one _).symm.trans_le
      (Real.rpow_le_rpow_of_exponent_ge ht hu' (by norm_num))
  have hh := (mul_le_mul_of_nonneg_left he hC.le).trans hQ
  have hp : (√C*(u:ℝ))^2 ≤ W^2 := by
    rw [mul_pow,Real.sq_sqrt hC.le,hU]
    linarith only [mul_le_mul_of_nonneg_left hh ht.le]
  exact le_of_sq_le_sq hp hW.le

theorem indexed_positions (hu : 0 < u) (hC : 0 < C) (hW : √C*(u:ℝ) ≤ W) (hB : 0 ≤ B) :
    B/W ≤ (B/√C)*(exchangeIndex u)^3 := by
  have ht : 0 < (u:ℝ) := by exact_mod_cast hu
  refine (div_le_div_of_nonneg_left hB (by positivity) hW).trans_eq ?_
  rw [exchangeIndex_cube hu]
  field_simp

end FPP3
