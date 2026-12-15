module

public import FPP3.Braids.RateGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finding a logarithmic interval of modest growth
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
variable {I A : ℝ → ℝ} {S T U V L ξ ζ : ℝ}

def LogGrowth (A : ℝ → ℝ) (α B L : ℝ) : Prop :=
  MonotoneOn A (Ici L) ∧ ∀ x : ℝ, L ≤ x → x-B ≤ A x ∧ A x ≤ α*x+B

def SlowWindow (A : ℝ → ℝ) (ξ γ t : ℝ) : Prop :=
  ∀ y : ℝ, t-ξ ≤ y → y ≤ t → A t - A y ≤ γ/2+(t-y)/2

theorem slow_window_start (h : LogGrowth A α B L)
    (ht : L+ξ ≤ t) (ha : A t - A (t-ξ) ≤ γ/2) : SlowWindow A ξ γ t := by
  intro y hy hy'
  have he : L ≤ t-ξ := by linarith
  have hh := h.1 he (he.trans hy) hy
  linarith only [hh,ha,hy']

theorem slow_window_step (h : LogGrowth A α B L)
    (ht : L+ξ ≤ t) (hξ : 0 < ξ) (hδ : 0 < δ) (hg : δ ≤ γ)
    (hs : SlowWindow A ξ γ t) (ha : A (t+δ) - A t ≤ δ/2) :
    SlowWindow A ξ γ (t+δ) := by
  intro y hy hy'
  rcases le_total y t with he | he
  · have hh := hs y (by linarith) he
    linarith only [ha,hh]
  have hb : L ≤ t := by linarith
  have hh := h.1 hb (hb.trans he) he
  linarith only [ha,hh,hy',hg]

theorem slow_window_exists (hξ : 0 < ξ) (hg : α*ξ < γ/2) (B L : ℝ) :
    ∃ U : ℝ, ∀ A : ℝ → ℝ, LogGrowth A α B L →
      ∃ t : ℝ, L+ξ ≤ t ∧ t ≤ U ∧ SlowWindow A ξ γ t := by
  have hp := sub_pos.mpr hg
  obtain ⟨N,hN⟩ := exists_nat_gt ((α*L+2*B-L)/(γ/2-α*ξ))
  let U := L+(N:ℝ)*ξ
  refine ⟨U,?_⟩
  intro A h
  by_contra hf
  have he (n : ℕ) (hn : n ≤ N) :
      A L + (n:ℝ)*(γ/2) ≤ A (L+(n:ℝ)*ξ) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have hh := ih (Nat.le_of_succ_le hn)
      let t := L+(↑(n+1):ℝ)*ξ
      have ht : L+ξ ≤ t := by
        unfold t
        push_cast
        linarith only [mul_nonneg (Nat.cast_nonneg n) hξ.le]
      have ht' : t ≤ U :=
        add_le_add_right (mul_le_mul_of_nonneg_right (by exact_mod_cast hn) hξ.le) _
      have hu : γ/2 < A t-A (t-ξ) :=
        lt_of_not_ge fun ha => hf ⟨t,ht,ht',slow_window_start h ht ha⟩
      have hu' : t-ξ = L+(n:ℝ)*ξ := by unfold t; push_cast; ring
      rw [hu'] at hu
      change A L + (↑(n+1):ℝ)*(γ/2) ≤ A t
      push_cast
      linarith only [hu,hh]
  have h₀ := (h.2 L le_rfl).1
  have h₁ := (h.2 U (le_add_of_nonneg_right (by positivity))).2
  unfold U at h₁
  linarith only [h₀,h₁,he N le_rfl,(div_lt_iff₀ hp).mp hN]

end FPP3
