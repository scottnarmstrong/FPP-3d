module

public import FPP3.Braids.PathScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A maximal inequality with the strict gain from midpoint comparison
-/

@[expose] public section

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


noncomputable def pathGap := (2 - pathDoubling) / 4

theorem pathGap_pos : 0 < pathGap :=
  div_pos (sub_pos.mpr pathDoubling_lt) (by norm_num)

noncomputable def pathBoost (A : ℝ) := max 1 (A/(16*pathGap^2))

theorem pathBoost_one (A : ℝ) : 1 ≤ pathBoost A := le_max_left _ _

theorem pathBoost_sq (A : ℝ) : A ≤ 16*pathGap^2*pathBoost A := by
  have hp := pathGap_pos
  rw [mul_comm]
  exact (div_le_iff₀ (by positivity)).mp (le_max_right _ _)

theorem path_gain (hM : 1 ≤ M) (hT : 0 < T)
    (hd : 2*V ≤ pathDoubling*M*T + d) (he : d^2 ≤ A*(M*T^2)) :
    V/T ≤ (1-pathGap)*M + pathGap*pathBoost A := by
  have hm := zero_le_one.trans hM
  have hp := pathGap_pos
  have hb := zero_le_one.trans (pathBoost_one A)
  have hc : d ≤ 2*pathGap*(M+pathBoost A)*T := by
    refine le_of_sq_le_sq (he.trans ?_) (by positivity)
    have hh := mul_le_mul_of_nonneg_right (pathBoost_sq A) (show 0 ≤ M*T^2 by positivity)
    have hu := mul_nonneg (sq_nonneg (pathGap*T)) (sq_nonneg (M-pathBoost A))
    linarith only [hh,hu]
  rw [div_le_iff₀ hT]
  unfold pathGap at hc ⊢
  linarith only [hc,hd]

theorem path_maximal {I : Type*} {S : Set I} {V T : I → ℝ}
    (hs : S.Nonempty) (hb : BddAbove ((fun t => V t/T t) '' S))
    (ht : ∀ t ∈ S, 0 < T t)
    (hu : ∀ M : ℝ, 1 ≤ M → (∀ t ∈ S, V t ≤ M*T t) →
      ∀ t ∈ S, ∃ d : ℝ, 2*V t ≤ pathDoubling*M*T t + d ∧ d^2 ≤ A*(M*(T t)^2)) :
    ∀ t ∈ S, V t ≤ pathBoost A * T t := by
  let R := sSup ((fun t => V t/T t) '' S)
  let M := max 1 R
  have hm : 1 ≤ M := le_max_left _ _
  have hv (t : I) (h : t ∈ S) : V t ≤ M*T t :=
    (div_le_iff₀ (ht t h)).mp ((le_csSup hb (mem_image_of_mem _ h)).trans (le_max_right _ _))
  have hr : R ≤ (1-pathGap)*M + pathGap*pathBoost A := by
    refine csSup_le (hs.image _) ?_
    rintro _ ⟨t,h,rfl⟩
    obtain ⟨d,hd,he⟩ := hu M hm hv t h
    exact path_gain hm (ht _ h) hd he
  have he : M ≤ pathBoost A := by
    rcases max_choice 1 R with h | h
    · exact h.trans_le (pathBoost_one A)
    change M = R at h
    exact le_of_mul_le_mul_left (by linarith only [hr,h] : pathGap*M ≤ pathGap*pathBoost A)
      pathGap_pos
  exact fun t h => (hv t h).trans (mul_le_mul_of_nonneg_right he (ht _ h).le)

end FPP3
