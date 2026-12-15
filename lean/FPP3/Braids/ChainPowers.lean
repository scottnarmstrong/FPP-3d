module

public import FPP3.Braids.FailedMarks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Recovering the mesh powers from the finite chain estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {Ω U₀ : Type*} [MeasurableSpace Ω] [TopologicalSpace U₀]
variable {J₁ : Ω → RationalTrajectory × RationalTrajectory → Prop}
variable {E₀ : Set (RationalTrajectory × RationalTrajectory)}
variable {H' W' : ℝ} {r' : ℚ} {D₁ A₁ : Set RationalField}
variable {E₁ E₂ : Set BraidSpace}
variable {ι κ : Type*} {y₂ : MarkCenter} {K₀ : ℝ} {ν₀ : Measure Ω}
variable {μ : Measure Ω} [IsProbabilityMeasure μ] {f : Ω → ℝ} {D₀ : Set Ω}
variable {g₀ : ι → Ω → ℝ} {A₀ : ι → Set Ω} {J₂ : κ → ι → Set Ω} {S₀ : Finset κ}
variable {P₀ P₁ : RationalField → RationalTrajectory} {e₀ : BraidSpace}
variable {o₀ : MeshSite ν (1/5) n}
variable {E₀' : MeshSite ν (1/5) n → Set RationalField}
variable {r₀ : ℕ → ℚ} {W₀ H₀ K₁ : ℕ → ℝ} {Y₁ : ℕ → MarkCenter → Set RationalField}
variable {Pₐ : ℕ} {a₃ b₃ : ℚ} {ν' : ProbabilityMeasure RationalField}
variable {r₁ : ℕ → ℚ} {W₁ H₁ K₂ : ℕ → ℝ} {M₁ : ℕ → MarkCenter → Set RationalField}
variable {J₁' : Finset (MeshSite ν (1/5) n)} {R₁ c₁ c₂ τ₀ : ℝ} {S₁ : Finset ℕ}


theorem fineBill_power (K β γ : ℝ) (n : ℕ) :
    fineBill K β n * (dyadicSize n)^γ =
      507*K*(dyadicSize n)^(γ-((51:ℝ)/20)*β) := by
  rw [fineBill,mul_assoc,← Real.rpow_add (dyadicSize_pos n)]
  congr 2
  ring

theorem failure_power (hν : MomentLimit ν) (hK : 1 ≤ K) (hA : 0 ≤ A)
    (hB : 0 ≤ B) (hβ : 0 ≤ β) (hγ : γ ≤ 10) :
    ∀ᶠ n : ℕ in atTop, ∀ (T : Finset ℕ), (∀ j ∈ T, j ≤ n) →
      ∀ D : ℝ, 0 ≤ D → D ≤ (dyadicSize n)^16 →
        (Fintype.card (MeshSite ν (1/5) n):ℝ)*D +
          (T.card:ℝ)*(fineBill K β n*A*B*(dyadicSize n)^γ) ≤
          (1+2*507*K*A*B)*(n:ℝ)*(dyadicSize n)^(γ-((51:ℝ)/20)*β) := by
  filter_upwards [meshSite_card hν (by norm_num : (0:ℝ)<1/5) (by norm_num),
    eventually_ge_atTop 1] with n hn hn'
  intro T ht D hD hD'
  have hp := dyadicSize_pos n
  have hh : (1:ℝ) ≤ n := by exact_mod_cast hn'
  have hc : (T.card:ℝ) ≤ 2*(n:ℝ) := by
    have hs : T ⊆ Finset.range (n+1) :=
      fun j hj => Finset.mem_range.mpr (Nat.lt_succ_of_le (ht j hj))
    have he := (Finset.card_le_card hs).trans_eq (Finset.card_range _)
    have he' : (T.card:ℝ) ≤ n+1 := by exact_mod_cast he
    linarith only [he',hh]
  have hi : ((2:ℝ)^n)^6 * (dyadicSize n)^16 = (dyadicSize n)^((10:ℕ):ℝ) := by
    rw [Real.rpow_natCast,dyadicSize]
    field_simp
  have hl := (mul_le_mul hn hD' hD (by positivity)).trans_eq hi
  have hg := Real.rpow_le_rpow_of_exponent_ge hp (dyadicSize_le n)
    (by push_cast;linarith only [hγ,hβ] : γ-((51:ℝ)/20)*β ≤ ((10:ℕ):ℝ))
  have hl' := (hl.trans hg).trans (le_mul_of_one_le_left (by positivity) hh)
  have hh' := mul_le_mul_of_nonneg_right hc (mul_nonneg
    (mul_nonneg (mul_nonneg (fineBill_nonneg hK β n) hA) hB)
    (Real.rpow_nonneg hp.le γ))
  refine (add_le_add hl' hh').trans_eq ?_
  rw [show fineBill K β n*A*B*(dyadicSize n)^γ =
    (fineBill K β n*(dyadicSize n)^γ)*A*B by ring,fineBill_power]
  ring

end FPP3
