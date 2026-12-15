module

public import FPP3.Braids.ResidualAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A deterministic list of intervals for testing meetings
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
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


def meetingLeft (a h : ℚ) (i : Fin N) : ℚ := a + (i.val:ℚ)*h

def meetingRight (a h : ℚ) (i : Fin N) : ℚ := meetingLeft a h i + h

theorem meetingNet_strict (a : ℚ) (hh : 0 < h) (i : Fin N) :
    meetingLeft a h i < meetingRight a h i :=
  lt_add_of_pos_right _ hh

theorem meetingNet_cover (hh : 0 < h) (hN : b ≤ a+(N:ℚ)*h)
    (hc : a ≤ c) (hd : d ≤ b) (he : 2*h ≤ d-c) :
    ∃ i : Fin N, c ≤ meetingLeft a h i ∧ meetingRight a h i ≤ d := by
  let j := ⌈(c-a)/h⌉₊
  have hj : (c-a)/h ≤ (j:ℚ) := Nat.le_ceil _
  have hj' : (j:ℚ) < (c-a)/h+1 := Nat.ceil_lt_add_one
    (div_nonneg (sub_nonneg.mpr hc) hh.le)
  rw [div_le_iff₀ hh] at hj
  have ht : (j:ℚ)*h < c-a+h := by
    have hg := mul_lt_mul_of_pos_right hj' hh
    rwa [add_mul,div_mul_cancel₀ _ hh.ne',one_mul] at hg
  have hk : (j:ℚ) < N := by
    apply lt_of_mul_lt_mul_right _ hh.le
    linarith
  exact ⟨⟨j,by exact_mod_cast hk⟩,by change c ≤ a+(j:ℚ)*h; linarith,
    by change a+(j:ℚ)*h+h ≤ d; linarith⟩

theorem trackGraph_mono (hc : a ≤ c) (hd : d ≤ b) (w : RationalTrajectory) :
    trackGraph c d w ⊆ trackGraph a b w :=
  closure_mono (image_mono (Icc_subset_Icc hc hd))

def MeetsEvery (a b : ℚ) (ℓ : ℝ) (w w' : RationalTrajectory) : Prop :=
  ∀ c d : ℚ, a ≤ c → d ≤ b → ℓ ≤ (d:ℝ)-c →
    ¬ Disjoint (trackGraph c d w) (trackGraph c d w')

theorem meetingNet_meets (hh : 0 < h) (hN : b ≤ a+(N:ℚ)*h)
    (hw : ∀ i : Fin N, a ≤ meetingLeft a h i → meetingRight a h i ≤ b →
      ¬ Disjoint (trackGraph (meetingLeft a h i) (meetingRight a h i) w)
        (trackGraph (meetingLeft a h i) (meetingRight a h i) w')) :
    MeetsEvery a b (2*(h:ℝ)) w w' := by
  intro c d hc hd he hg
  obtain ⟨i,hl,hr⟩ := meetingNet_cover hh hN hc hd (by exact_mod_cast he)
  exact hw i (hc.trans hl) (hr.trans hd)
    (hg.mono (trackGraph_mono hl hr _) (trackGraph_mono hl hr _))

end FPP3
