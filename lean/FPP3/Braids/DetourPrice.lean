module

public import FPP3.Braids.ExchangeError
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Collecting the local price decreases with a common exchange pattern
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

noncomputable def detourPrice (τ : ℕ → ℚ) (S : Finset (Fin m))
    (V : RationalField × RationalField) (w : RationalTrajectory)
    (v : Fin N → ℕ → BraidSpace) : ℝ :=
  ∑ j : Fin N, stepPrice (τ j.val) (τ (j.val+1)) S V
    (w (τ j.val)) (w (τ (j.val+1))) (v j)

def cheapDetour (τ : ℕ → ℚ) (N : ℕ) (S : Finset (Fin m)) (H D : ℝ) :
    Set (RationalField × RationalField) :=
  {V | ∃ (w : RationalTrajectory) (v : Fin N → ℕ → BraidSpace),
    ‖w (τ 0)‖ ≤ H ∧ ‖w (τ N)‖ ≤ H ∧ detourPrice τ S V w v < D}

theorem detour_saving (hm : 0 < m) (hτ : LargeBlocks τ N) {J : Finset (Fin N)}
    (hh : ∀ j ∈ J, GainAt τ w V j S₀) :
    ∃ v : Fin N → ℕ → BraidSpace, detourPrice τ S₀ V w v + J.card ≤ trailCost τ N S₀ V w := by
  have he (j : Fin N) : ∃ z : ℕ → BraidSpace,
      stepPrice (τ j.val) (τ (j.val+1)) S₀ V (w (τ j.val)) (w (τ (j.val+1))) z +
        (if j ∈ J then 1 else 0) ≤
      stepPrice (τ j.val) (τ (j.val+1)) S₀ V (w (τ j.val)) (w (τ (j.val+1)))
        (middleNodes w (τ j.val) m) := by
    by_cases hj : j ∈ J
    · rw [ite_eq_left hj]
      exact stepPrice_gain hm hτ (hh j hj)
    rw [ite_eq_right hj]
    exact ⟨_,(add_zero _).le⟩
  choose v hv using he
  have hf := Finset.sum_le_sum (s := Finset.univ) fun j _ => hv j
  rw [Finset.sum_add_distrib,sum_on_set,mul_one] at hf
  exact ⟨v,hf⟩

theorem detour_from_opportunity (hm : 0 < m) (hτ : LargeBlocks τ N)
    (h : AllOpportunities τ N m H B V)
    (hw : ‖w (τ 0)‖ ≤ H) (ha : ActionLe V.1 w (Icc (τ 0) (τ N)) (τ 0) (τ N) N) :
    ∃ (S : Finset (Fin m)) (v : Fin N → ℕ → BraidSpace),
      detourPrice τ S V w v + gainFraction m * N ≤ trailCost τ N S V w := by
  obtain ⟨S,J,hJ,hh⟩ := h.pattern hw ha
  obtain ⟨v,hv⟩ := detour_saving hm hτ hh
  exact ⟨S,v,(add_le_add le_rfl hJ).trans hv⟩

theorem gainFraction_le_one (m : ℕ) : gainFraction m ≤ 1 := by
  refine (gainFraction_anti (Nat.zero_le _)).trans ?_
  norm_num [gainFraction]

theorem budget_for_gain {k : ℕ} (hD : 16*D ≤ gainFraction k * N) : D ≤ N := by
  have hh := mul_le_mul_of_nonneg_right (gainFraction_le_one k) (Nat.cast_nonneg N : (0:ℝ) ≤ N)
  linarith only [hD,hh,(Nat.cast_nonneg N : (0:ℝ) ≤ N)]

end FPP3
