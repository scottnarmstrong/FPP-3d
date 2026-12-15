module

public import FPP3.Braids.DetourBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of close pairs with a single low endpoint price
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
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {G₀ : PieceRow N m} {v₁ : Fin N → ℕ → BraidSpace}

noncomputable def opportunityError (H : ℝ) (N : ℕ) : ℝ :=
  (2*(⌈H⌉₊:ℝ)+3)^2 * (4*exp (-(N:ℝ)))

theorem exchange_bound (hν : ScaledModel ν ρ)
    (hτ : LargeBlocks τ N) (hN : 0 < N) (hm : 0 < m) (hk : m ≤ k)
    (hδ : 0 ≤ δ) (hε : 0 ≤ ε)
    (he : 8*(k:ℝ)*ε ≤ gainFraction k) (hD : 16*D ≤ gainFraction k * N)
    (ho : (fieldPairLaw ν).real {V | ¬ AllOpportunities τ N m H B V} ≤ opportunityError H N) :
    (fieldPairLaw ν).real (closePair (τ 0) (τ N) H D δ) ≤
      opportunityError H N +
      2*(ν : Measure RationalField).real {X | ¬ MiddleControl X τ N m H δ ε} +
      2^k * (2*(ν : Measure RationalField).real
        (endpointDiscount (τ 0) (τ N) H (blockDiscount k N))) := by
  let A := {X | ¬ MiddleControl X τ N m H δ ε}
  let E := {V | ¬ AllOpportunities τ N m H B V}
  have hh : closePair (τ 0) (τ N) H D δ ⊆
      (E ∪ (Prod.fst ⁻¹' A ∪ Prod.snd ⁻¹' A)) ∪ anyDetour τ N m H (blockDiscount k N) := by
    intro V h
    by_cases hv : AllOpportunities τ N m H B V
    · by_cases hx : MiddleControl V.1 τ N m H δ ε
      · by_cases hy : MiddleControl V.2 τ N m H δ ε
        · exact Or.inr (mem_iUnion.mpr (closePair_detour hτ hN hm hk hδ hε he hD hx hy hv h))
        exact Or.inl (Or.inr (Or.inr hy))
      exact Or.inl (Or.inr (Or.inl hx))
    exact Or.inl (Or.inl hv)
  refine (measureReal_mono hh).trans ((measureReal_union_le _ _).trans (add_le_add
    ((measureReal_union_le _ _).trans (add_le_add ho (pair_projection_failure ν))) ?_))
  exact (anyDetour_bound hν hm hτ _ _).trans
    (mul_le_mul_of_nonneg_right (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) hk)
      (mul_nonneg (by norm_num) measureReal_nonneg))

theorem middleControl_failure (hm : 0 < m) (hk : m ≤ k)
    (h : ∀ a : ℚ, (ν : Measure RationalField).real
      {X | ¬ RationalModulus X a (a+1) (1/(k:ℝ)) H δ ε} ≤ v) (τ : ℕ → ℚ) (N : ℕ) :
    (ν : Measure RationalField).real {X | ¬ MiddleControl X τ N m H δ ε} ≤ N*v := by
  conv_rhs => rw [← Fintype.card_fin N]
  refine finite_failure_union (fun X hX => ?_) (fun i : Fin N => h (1+τ i.val))
  by_contra hn
  apply hX
  intro j hj
  have he : RationalModulus X (1+τ j) (1+τ j+1) (1/(k:ℝ)) H δ ε :=
    of_not_not fun h' => hn (mem_iUnion.mpr ⟨⟨j,hj⟩,h'⟩)
  have hl := one_div_le_one_div_of_le (by exact_mod_cast hm : 0 < (m:ℝ))
    (show (m:ℝ) ≤ k by exact_mod_cast hk)
  exact fun _ _ _ _ ha hb ht hc hd hu => he _ _ _ _ ha hb (hl.trans ht) hc hd (hl.trans hu)

end FPP3
