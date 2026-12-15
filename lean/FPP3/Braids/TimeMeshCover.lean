module

public import FPP3.Braids.ResidualHolder
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform rational time nets for intervals of bounded length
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


def timeNet (a b : ℚ) (N : ℕ) (i : Fin (N+1)) : ℚ := uniformTimes a b N i.val

theorem timeNet_mem (hab : a < b) (hN : 0 < N) (i : Fin (N+1)) :
    timeNet a b N i ∈ Icc a b :=
  uniformTimes_mem hab hN (Nat.le_of_lt_succ i.isLt)

theorem timeNet_cover (hab : a < b) (hN : 0 < N) (hl : l ∈ Icc a b) :
    ∃ i : Fin (N+1), |(l:ℝ)-timeNet a b N i| ≤ ((b:ℝ)-a)/N := by
  let r := (b-a)/(N:ℚ)
  have hr : 0 < r := div_pos (sub_pos.mpr hab) (by positivity)
  have he : l-a ≤ (N:ℚ)*r := by
    unfold r
    rw [mul_div_cancel₀ _ (by positivity)]
    exact sub_le_sub hl.2 le_rfl
  let j := ⌊(l-a)/r⌋₊
  have hj : (j:ℚ) ≤ (l-a)/r := Nat.floor_le (div_nonneg (sub_nonneg.mpr hl.1) hr.le)
  have hj' : j ≤ N := by exact_mod_cast hj.trans ((div_le_iff₀ hr).mpr he)
  have hk : (l-a)/r < (j:ℚ)+1 := Nat.lt_floor_add_one _
  rw [le_div_iff₀ hr] at hj
  rw [div_lt_iff₀ hr] at hk
  refine ⟨⟨j,Nat.lt_succ_of_le hj'⟩,?_⟩
  have hh : |l-(a+(j:ℚ)*r)| ≤ r := by
    rw [abs_of_nonneg (by linarith : 0 ≤ l-(a+(j:ℚ)*r))]
    linarith
  change |(l:ℝ)-((a+(j:ℚ)*r:ℚ):ℝ)| ≤ _
  exact_mod_cast hh

theorem holder_mesh_size (hT : 0 < T) (hR : 0 ≤ R) (hδ : 0 < δ) :
    ∃ N : ℕ, 0 < N ∧ 2*R*√(T/N) ≤ δ := by
  let r := δ/(2*R+1)
  have hr : 0 < r := by unfold r; positivity
  obtain ⟨N,hN⟩ := exists_nat_gt (T/r^2)
  have hn : (0:ℝ) < N := (show 0 < T/r^2 by positivity).trans hN
  have h : T/N ≤ r^2 := (div_le_iff₀' hn).mpr ((div_lt_iff₀ (pow_pos hr 2)).mp hN).le
  refine ⟨N,by exact_mod_cast hn,?_⟩
  have he := (Real.sqrt_le_sqrt h).trans_eq (Real.sqrt_sq hr.le)
  exact (mul_le_mul (le_add_of_nonneg_right zero_le_one) he (by positivity)
    (by positivity : 0 ≤ 2*R+1)).trans_eq (mul_div_cancel₀ _ (by positivity))

end FPP3
