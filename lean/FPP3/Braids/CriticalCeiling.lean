module

public import FPP3.Braids.SiteScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cancellation of the natural powers in the unsigned mass ceiling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}
variable {χ β₀ : ℝ}


theorem gauge_cube (hh : 0 < T) (hQ : 0 < Q) (hc : Q ≤ C*T^((1:ℝ)/3)) :
    Q^3 ≤ C^3*T := by
  refine (pow_le_pow_left₀ hQ.le hc 3).trans_eq ?_
  rw [mul_pow,← Real.rpow_mul_natCast hh.le,show (1:ℝ)/3*↑(3:ℕ) = 1 by norm_num,
    Real.rpow_one]

theorem critical_ceiling (hν : MomentLimit ν) (hr : ρ ≤ 1/3) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ, ((2^n:ℕ):ℝ)*motionWidth ν ρ n*motionGauge ν ρ n ≤ C := by
  obtain ⟨C,hC,hh⟩ := gaugeEnvelope_upper hν hr
  refine ⟨√(C^3),by positivity,?_⟩
  intro n
  have hp := dyadicSize_pos n
  have hQ := motionGauge_pos hν hr n
  have hW := motionWidth_pos hν hr n
  have he := gauge_cube hp hQ (hh _ hp (dyadicSize_le n))
  have hi : ((2^n:ℕ):ℝ) * dyadicSize n = 1 := by
    simp only [Nat.cast_pow,Nat.cast_ofNat,dyadicSize]
    exact mul_inv_cancel₀ (by positivity)
  rw [← sq_le_sq₀ (by positivity) (Real.sqrt_nonneg _),Real.sq_sqrt (by positivity),
    mul_pow,mul_pow,motionWidth_sq hν hr]
  calc
    _ = ((2^n:ℕ):ℝ)^2*dyadicSize n*motionGauge ν ρ n^3 := by ring
    _ ≤ ((2^n:ℕ):ℝ)^2*dyadicSize n*(C^3*dyadicSize n) :=
      mul_le_mul_of_nonneg_left he (by positivity)
    _ = (((2^n:ℕ):ℝ)*dyadicSize n)^2*C^3 := by ring
    _ = _ := by rw [hi,one_pow,one_mul]

theorem massCeiling_log (hν : MomentLimit ν) (hr : ρ ≤ 1/3)
    (hγ : 0 ≤ γ) (hβ : 0 ≤ β) :
    ∃ C : ℝ, 0 < C ∧ ∀ n : ℕ,
      massCeiling n (meshEntrance ν ρ γ n) (meshPrice ν ρ β n) ≤
        C * meshSteepness γ (dyadicSize n) * meshSteepness β (dyadicSize n) := by
  obtain ⟨C,hC,hh⟩ := critical_ceiling hν hr
  refine ⟨6*C,by positivity,?_⟩
  intro n
  have he := meshSteepness_one hγ (dyadicSize_pos n) (dyadicSize_le n)
  have he' := meshSteepness_one hβ (dyadicSize_pos n) (dyadicSize_le n)
  unfold massCeiling meshEntrance meshPrice
  have hi := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (hh n) (zero_le_one.trans he)) (zero_le_one.trans he')
  linarith only [hi]

end FPP3
