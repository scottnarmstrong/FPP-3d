module

public import FPP3.Braids.DyadicObstruction
public import FPP3.Braids.RecordSelection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous record annuli with nonvanishing signed derivative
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}


def SignedRecords (ν : ProbabilityMeasure RationalField) (e₀ : BraidSpace) : Prop :=
  ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧
    ∀ ρ b η : ℝ, 0 < ρ → ρ < 1/3 → 0 < b → 0 < η → η < 1 →
    ∃ a₁ c d : ℝ, 0 < a₁ ∧ a₁ < b ∧ 0 < c ∧ 0 < d ∧
      ∀ a α M : ℝ, 0 < a → a ≤ a₁ → 2 < α → 0 ≤ M → ∃ᶠ n in atTop,
        DyadicObstruction ν e₀ s t ε α M n ∧
        SelectedRecords ν ρ a b n c ∧ SelectedRecords ν ρ (1-η) (1-η/2) n d

theorem MomentLimit.signed_records (hν : MomentLimit ν) (he : ‖e₀‖ = 1) :
    SignedRecords ν e₀ := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := dyadic_obstruction hν.1 he
  refine ⟨s,t,ε,hs,hst,hε,?_⟩
  intro ρ b η hρ hr hb hη hη'
  obtain ⟨a₁,c,d,ha,ha',hc,hd,hm⟩ := simultaneous_records hν hρ hr hb hη hη'
  refine ⟨a₁,c,d,ha,ha',hc,hd,?_⟩
  intro a α M ha₀ ha₁ hα hM
  exact ((hm a ha₀ ha₁).and_eventually (hh α M hα hM)).mono fun _ hn => ⟨hn.2,hn.1⟩

end FPP3
