module

public import FPP3.Braids.IndexedRecord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fitting a uniform row of blocks between three and four time units long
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

theorem large_grid (ht : 12 ≤ (b:ℝ)-a) :
    ∃ N : ℕ, 0 < N ∧ ((b:ℝ)-a)/4 ≤ N ∧ (N:ℝ) ≤ (b:ℝ)-a ∧
      LargeBlocks (uniformTimes a b N) N := by
  let N := ⌊((b:ℝ)-a)/3⌋₊
  have hn : (N:ℝ) ≤ ((b:ℝ)-a)/3 := Nat.floor_le (by linarith)
  have he : ((b:ℝ)-a)/3 < (N:ℝ)+1 := Nat.lt_floor_add_one _
  have hp : (0:ℝ) < N := by linarith
  have hN : 0 < N := by exact_mod_cast hp
  have hab : a < b := by exact_mod_cast (show (a:ℝ) < b by linarith)
  refine ⟨N,hN,by linarith,by linarith,uniformTimes_strict hab hN,?_⟩
  intro j _
  rw [uniformTimes_step]
  have hq : (0:ℚ) < N := by exact_mod_cast hN
  constructor
  · rw [le_div_iff₀ hq]
    exact_mod_cast (show 3*(N:ℝ) ≤ (b:ℝ)-a by linarith)
  rw [div_le_iff₀ hq]
  exact_mod_cast (show (b:ℝ)-a ≤ 4*(N:ℝ) by linarith)

theorem outer_grid (hu : 0 < u) (ht : 12 ≤ ((b:ℝ)-a)*exchangeIndex u^3) :
    ∃ N : ℕ, 0 < N ∧ ((b:ℝ)-a)*exchangeIndex u^3/4 ≤ N ∧
      (N:ℝ) ≤ ((b:ℝ)-a)*exchangeIndex u^3 ∧
      LargeBlocks (uniformTimes (a/u) (b/u) N) N := by
  have he : ((b/u:ℚ):ℝ)-((a/u:ℚ):ℝ) = ((b:ℝ)-a)*exchangeIndex u^3 := by
    rw [Rat.cast_div,Rat.cast_div,← sub_div,exchangeIndex_cube hu,← div_eq_mul_one_div]
  have hh := large_grid (b := b/u) (a := a/u) (ht.trans_eq he.symm)
  rwa [he] at hh

theorem indexed_charge (hu : 0 < u) (hT : 0 < s) (hC : 0 < C)
    (hQ : C*(u:ℝ)^((2:ℝ)/3) ≤ Q)
    (hN : s*exchangeIndex u^3/4 ≤ (N:ℝ)) :
    (s*C/4)*exchangeIndex u ≤ (N:ℝ)*Q := by
  have hp := exchangeIndex_pos hu
  have hq : C ≤ Q*exchangeIndex u ^ 2 := by
    have ht : 0 < (u:ℝ) := by exact_mod_cast hu
    rw [exchangeIndex_square hu,← div_eq_mul_one_div,le_div_iff₀ (by positivity)]
    exact hQ
  calc
    (s*C/4)*exchangeIndex u = s*exchangeIndex u/4*C := by ring
    _ ≤ s*exchangeIndex u/4*(Q*exchangeIndex u^2) :=
      mul_le_mul_of_nonneg_left hq (by positivity)
    _ = s*exchangeIndex u^3/4*Q := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right hN ((mul_nonneg hC.le (Real.rpow_nonneg
      (by exact_mod_cast hu.le : 0 ≤ (u:ℝ)) _)).trans hQ)

end FPP3
