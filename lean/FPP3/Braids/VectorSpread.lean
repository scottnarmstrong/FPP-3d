module

public import FPP3.Braids.TentPerturbation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reducing a position diameter to two linear observables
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


noncomputable def transverseAxis (i : Fin 2) : BraidSpace := EuclideanSpace.single i (1:ℝ)

theorem transverseAxis_unit (i : Fin 2) : ‖transverseAxis i‖ = 1 := by
  simp [transverseAxis]

theorem transverseAxis_inner (i : Fin 2) (x : BraidSpace) : ⟪x,transverseAxis i⟫ = x i := by
  simp [transverseAxis,EuclideanSpace.inner_single_right]

theorem transverse_diameter (hκ : 0 ≤ κ)
    (h : ∀ i, |⟪x,transverseAxis i⟫ - ⟪y,transverseAxis i⟫| ≤ κ) :
    dist x y ≤ 2*κ := by
  have he (i : Fin 2) : ((x-y) i)^2 ≤ κ^2 := by
    have hh := h i
    rw [transverseAxis_inner,transverseAxis_inner] at hh
    exact (sq_abs _).symm.trans_le (pow_le_pow_left₀ (abs_nonneg _) hh 2)
  rw [dist_eq_norm]
  apply le_of_sq_le_sq _ (by positivity)
  rw [EuclideanSpace.real_norm_sq_eq,Fin.sum_univ_two]
  linarith only [he 0,he 1,sq_nonneg κ]

def vectorSpread (a b : ℚ) (G : RationalTrajectory → ℝ)
    (F₀ : RationalTrajectory → BraidSpace) (B D τ₀ K : ℝ) : Set RationalField :=
  {X | ∃ w w', NearPrice X a b G B D τ₀ w ∧ NearPrice X a b G B D τ₀ w' ∧
    K < dist (F₀ w) (F₀ w')}

theorem vectorSpread_net (hκ : 0 ≤ κ) (a b : ℚ) (G : RationalTrajectory → ℝ)
    (F₀ : RationalTrajectory → BraidSpace) (B D τ₀ : ℝ) :
    vectorSpread a b G F₀ B D τ₀ (2*κ) ⊆ ⋃ i : Fin 2,
      priceSpread a b G (fun w => ⟪F₀ w,transverseAxis i⟫) B D τ₀ κ := by
  rintro X ⟨w,z,hw,hz,h⟩
  by_contra he
  refine (not_le_of_gt h) (transverse_diameter hκ ?_)
  intro i
  rw [abs_le]
  constructor
  · by_contra! hh
    exact he (mem_iUnion.mpr ⟨i,w,z,hw,hz,by linarith⟩)
  by_contra! hh
  exact he (mem_iUnion.mpr ⟨i,z,w,hz,hw,by linarith⟩)

theorem vectorSpread_tail (hκ : 0 ≤ κ)
    (h : ∀ e₀ : BraidSpace, ‖e₀‖ = 1 →
      (ν : Measure RationalField).real
        (priceSpread a b G (fun w => ⟪F₀ w,e₀⟫) B D τ₀ κ) ≤ ε) :
    (ν : Measure RationalField).real (vectorSpread a b G F₀ B D τ₀ (2*κ)) ≤ 2*ε := by
  have he := finite_failure_union (vectorSpread_net hκ a b G F₀ B D τ₀)
    (fun i => h _ (transverseAxis_unit i))
  simpa only [Fintype.card_fin,Nat.cast_ofNat] using he

end FPP3
