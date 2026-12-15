module

public import FPP3.Braids.Tuning
public import FPP3.Braids.UniformTimes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A chronological schedule of two separated visits per step
-/

@[expose] public section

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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}


def guideClock (a b r : ℚ) (k i : ℕ) : ℚ :=
  uniformTimes a b k (i/2) + if guideColor i then 2*r else 5*r

def guidePosition (Φ : Bool → ℚ → BraidSpace) (a b : ℚ) (k i : ℕ) : BraidSpace :=
  Φ (guideColor i) (uniformTimes a b k (i/2))

def GuideSchedule (a b r : ℚ) (k : ℕ) : Prop :=
  a < b ∧ 0 < r ∧ 0 < k ∧ 8*r ≤ (b-a)/k ∧ (b-a)/k ≤ 10*r

theorem GuideSchedule.times (h : GuideSchedule a b r k) (i : ℕ) :
    uniformTimes a b k (i/2)+r ≤ guideClock a b r k i ∧
    guideClock a b r k i+r+r ≤ uniformTimes a b k (i/2+1) := by
  obtain ⟨_,hr,_,hl,_⟩ := h
  have hh := uniformTimes_step a b k (i/2)
  unfold guideClock
  split <;> constructor <;> linarith only [hr,hl,hh]

theorem GuideSchedule.ordered (h : GuideSchedule a b r k) :
    OrderedBoxes (guideClock a b r k) r (2*k) := by
  intro i j hij _
  by_cases he : i/2 = j/2
  · have hh : guideColor i = true := by
      unfold guideColor
      exact decide_eq_true (by omega)
    have hh' : guideColor j = false := by
      unfold guideColor
      exact decide_eq_false (by omega)
    simp only [guideClock,hh,hh',he,ite_true,Bool.false_eq_true,ite_false]
    linarith only [h.2.1]
  have hl := (uniformTimes_strict h.1 h.2.2.1).monotone (show i/2+1 ≤ j/2 by omega)
  linarith only [hl,(h.times i).2,(h.times j).1,h.2.1]

theorem GuideSchedule.duration (h : GuideSchedule a b r k) (i : ℕ) :
    uniformTimes a b k (i+1)-uniformTimes a b k i ≤ 10*r :=
  (uniformTimes_step _ _ _ _).trans_le h.2.2.2.2

theorem guide_schedule (hr : 0 < r) (ha : 40*r ≤ b-a) :
    ∃ k, GuideSchedule a b r k := by
  let k := ⌊(b-a)/(8*r)⌋₊
  have hk : 1 ≤ k :=
    Nat.le_floor ((le_div_iff₀ (by positivity)).mpr (by norm_num; linarith only [hr,ha]))
  have hp : (0:ℚ) < k := by exact_mod_cast hk
  have h₀ : a < b := by linarith only [hr,ha]
  refine ⟨k,h₀,hr,hk,(le_div_iff₀ hp).mpr ?_,(div_le_iff₀ hp).mpr ?_⟩
  · have hh : (k:ℚ) ≤ (b-a)/(8*r) :=
      Nat.floor_le (div_nonneg (sub_nonneg.mpr h₀.le) (by positivity))
    rw [mul_comm]
    exact (le_div_iff₀ (by positivity)).mp hh
  have hh : (b-a)/(8*r) < (k:ℚ)+1 := Nat.lt_floor_add_one _
  rw [div_lt_iff₀ (by positivity)] at hh
  linarith only [ha,hh]

end FPP3
