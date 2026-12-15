module

public import FPP3.Braids.RestrictedSlopes
public import FPP3.Braids.SignedWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable minima on a fixed ball from a dense set of tests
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
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {Ω : Type*} [MeasurableSpace Ω] {G : Ω → RationalField} {F V : Ω → ℝ}
variable {J : Ω → RationalTrajectory → Prop} {L : Set RationalTrajectory}


noncomputable def ballSamples (R : ℝ) (n : ℕ) : BraidSpace :=
  if hr : 0 ≤ R then
    letI : Nonempty (closedBall (0:BraidSpace) R) := ⟨⟨0,mem_closedBall_self hr⟩⟩
    (denseSeq (closedBall (0:BraidSpace) R) n).val
  else 0

theorem ballSamples_mem (hR : 0 ≤ R) (n : ℕ) : ballSamples R n ∈ closedBall (0:BraidSpace) R := by
  rw [ballSamples,dite_eq_left hR]
  exact Subtype.property _

theorem ballSamples_lower (hR : 0 ≤ R) (hg : Continuous g₀)
    (h : ∀ n : ℕ, B ≤ g₀ (ballSamples R n)) (hx : x ∈ closedBall (0:BraidSpace) R) :
    B ≤ g₀ x := by
  let E := closedBall (0:BraidSpace) R
  let : Nonempty E := ⟨⟨0,mem_closedBall_self hR⟩⟩
  have he : ∀ n : ℕ, B ≤ g₀ (denseSeq E n).val := by
    intro n
    simpa only [ballSamples,dite_eq_left hR] using h n
  exact (denseRange_denseSeq E).induction_on (p:=fun z => B ≤ g₀ z.val) ⟨x,hx⟩
    (isClosed_le continuous_const (hg.comp continuous_subtype_val)) he

noncomputable def sampledInfimum (R : ℝ) (g₀ : BraidSpace → ℝ) : ℝ :=
  sInf (range (fun n => g₀ (ballSamples R n)))

theorem sampledInfimum_measurable {g : Ω → BraidSpace → ℝ}
    (hg : ∀ x, Measurable (fun ω => g ω x)) (R : ℝ) :
    Measurable (fun ω => sampledInfimum R (g ω)) := by
  refine measurable_real_infimum
    (U:=fun ω => range (fun n => g ω (ballSamples R n))) fun t => ?_
  have he : {ω | ∃ v ∈ range (fun n => g ω (ballSamples R n)), v ≤ t} =
      ⋃ n : ℕ, {ω | g ω (ballSamples R n) ≤ t} := by
    ext ω
    rw [mem_iUnion]
    constructor
    · rintro ⟨_,⟨n,rfl⟩,h⟩
      exact ⟨n,h⟩
    rintro ⟨n,h⟩
    exact ⟨_,⟨n,rfl⟩,h⟩
  rw [he]
  exact MeasurableSet.iUnion fun _ => measurableSet_le (hg _) measurable_const

theorem sampledInfimum_attained (hR : 0 ≤ R) (hg : Continuous g₀) :
    IsLeast (g₀ '' closedBall (0:BraidSpace) R) (sampledInfimum R g₀) := by
  obtain ⟨x,hx,hl⟩ := (isCompact_closedBall (0:BraidSpace) R).exists_isMinOn
    ⟨0,mem_closedBall_self hR⟩ hg.continuousOn
  have hs : g₀ x ∈ lowerBounds (range (fun n => g₀ (ballSamples R n))) := by
    rintro _ ⟨n,rfl⟩
    exact hl (ballSamples_mem hR n)
  have he : sampledInfimum R g₀ = g₀ x :=
    le_antisymm (ballSamples_lower hR hg (fun n => csInf_le ⟨_,hs⟩ ⟨n,rfl⟩) hx)
      (le_csInf (range_nonempty _) hs)
  rw [he]
  refine ⟨⟨x,hx,rfl⟩,?_⟩
  rintro _ ⟨y,hy,rfl⟩
  exact hl hy

end FPP3
