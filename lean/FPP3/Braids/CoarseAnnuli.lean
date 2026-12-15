module

public import FPP3.Braids.ActiveCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A linear number of occupied annuli on every large coarse range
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
variable {A : ℕ → Prop} {F : ℕ → ℝ} {a₀ b₀ p₀ q₀ : ℝ}

theorem LinearActivity.coarse (h : LinearActivity A F s C D)
    (hs : 0 < s) (hC : 0 < C) (hb : 0 < b₀) :
    ∃ a₁ c : ℝ, 0 < a₁ ∧ a₁ < b₀ ∧ 0 < c ∧
      ∀ a : ℝ, 0 < a → a ≤ a₁ → ∀ᶠ n in atTop, ManyAnnuli A a b₀ n c := by
  let a₁ := min (b₀/2) (s*b₀/2/C)
  let c := s*b₀/4
  have ha₁ : a₁ < b₀ := (min_le_left _ _).trans_lt (half_lt_self hb)
  have hc : 0 < c := by unfold c; positivity
  refine ⟨a₁,c/C,by unfold a₁; positivity,ha₁,by positivity,?_⟩
  intro a ha ha'
  have hg := sub_pos.mpr (ha'.trans_lt ha₁)
  have hu := (le_div_iff₀ hC).mp (ha'.trans (min_le_right _ _))
  filter_upwards [eventually_nat_linear hg 2,eventually_nat_linear hc (s+C+2*D)]
    with N hn hn'
  let m := ⌈a*N⌉₊
  let n := ⌊b₀*N⌋₊
  have hl : (m:ℝ) < a*N + 1 := Nat.ceil_lt_add_one (by positivity)
  have hr : b₀*N < (n:ℝ) + 1 := Nat.lt_floor_add_one _
  refine h.many hC (ceil_floor_gap ha.le hn) (Nat.le_ceil _) (Nat.floor_le (by positivity))
    (K := c) ?_
  unfold c at hn' ⊢
  linarith only [(h.1 m).2,(h.1 n).1,hn',mul_le_mul_of_nonneg_right hu (Nat.cast_nonneg N),
    mul_le_mul_of_nonneg_left hl.le hC.le,mul_le_mul_of_nonneg_left hr.le hs.le]

theorem coarse_records (hν : MomentLimit ν) (hρ : 0 < ρ) (hr : ρ < 1/3)
    (hb : 0 < b₀) :
    ∃ a₁ c : ℝ, 0 < a₁ ∧ a₁ < b₀ ∧ 0 < c ∧
      ∀ a : ℝ, 0 < a → a ≤ a₁ →
        ∀ᶠ n in atTop, ManyAnnuli (ActiveAnnulus ν ρ) a b₀ n c := by
  obtain ⟨_,_,_,hs,hC,h⟩ := gaugeHeight_activity hν hρ hr
  exact h.coarse hs hC hb

end FPP3
