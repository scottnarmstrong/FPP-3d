module

public import FPP3.Braids.ProfileTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous short continuation control at every mesh hat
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem hatTime_increment (hN : 0 < N) (j : ℕ) :
    (hatTime N (j+1):ℝ) - hatTime N j ≤ 1/(N:ℝ) := by
  rcases lt_or_ge j N with h|h
  · exact (hatTime_step h).le
  rw [hatTime_end hN (h.trans (Nat.le_succ j)),hatTime_end hN h,sub_self]
  positivity

theorem hatTime_span (hN : 0 < N) (hj : j ≤ N) :
    |(hatTime N (j+1):ℝ) - hatTime N (j-1)| ≤ 2*(1/(N:ℝ)) := by
  have ht := (hatTime_cut hN hj).2.2
  rw [abs_of_pos (sub_pos.mpr (by exact_mod_cast ht))]
  have hl := hatTime_increment hN (j-1)
  have hr := hatTime_increment hN j
  rcases Nat.eq_zero_or_pos j with rfl|hj'
  · change (hatTime N 1:ℝ) - hatTime N 0 ≤ _
    linarith only [hr,show 0 ≤ 1/(N:ℝ) by positivity]
  rw [Nat.sub_add_cancel hj'] at hl
  linarith only [hl,hr]

theorem hatTime_mesh (hj : j ≤ 2^n) :
    |(hatTime (2^n) (j+1):ℝ) - hatTime (2^n) (j-1)| ≤ 2*dyadicSize n := by
  exact (hatTime_span (by positivity) hj).trans_eq (by simp [dyadicSize])

theorem MeshProfiles.hat (h : MeshProfiles X n ℓ d₀ B) (hj : j ≤ 2^n) :
    DepartureControl X (hatTime (2^n) (j-1)) (hatTime (2^n) (j+1)) ((2:ℝ)^n) d₀ :=
  (h _ _ (hatTime_mem (by positivity) _) (hatTime_mem (by positivity) _) (hatTime_mesh hj)).1

theorem ProfilePowers.departure (h : ProfilePowers ν ρ α γ) (M : ℝ) (hM : 0 ≤ M) :
    ∀ᶠ n : ℕ in atTop, ∀ j ≤ 2^n,
      (ν : Measure RationalField).real
        {X | ¬DepartureControl X (hatTime (2^n) (j-1)) (hatTime (2^n) (j+1)) ((2:ℝ)^n)
          (meshEntrance ν ρ γ n)} ≤ (dyadicSize n)^M := by
  filter_upwards [h M hM] with n hn
  intro j hj
  refine (measureReal_mono ?_).trans hn
  exact fun _ hx hh => hx (MeshProfiles.hat hh hj)

end FPP3
