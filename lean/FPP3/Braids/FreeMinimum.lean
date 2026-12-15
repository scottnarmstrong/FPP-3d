module

public import FPP3.Braids.EnvelopeRadius
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The initial-price variational value and compact attainment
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


noncomputable def freeMinimum (X : RationalField) (ℓ : ℝ) (p : BraidSpace) : ℝ :=
  ⨅ z, freeEndpoint X ℓ p z

theorem freeEndpoint_continuous (X : RationalField) (ℓ : ℝ) (p : BraidSpace) :
    Continuous (freeEndpoint X ℓ p) :=
  (X unitStep).continuous.add ((startPenalty_continuous ℓ p).comp continuous_fst)

theorem freeMinimum_measurable (ℓ : ℝ) (p : BraidSpace) :
    Measurable (fun X => freeMinimum X ℓ p) := by
  let S := Set.range (denseSeq BraidPair)
  let : Countable S := (Set.countable_range (denseSeq BraidPair)).to_subtype
  have hd : Dense S := denseRange_denseSeq BraidPair
  have he (X : RationalField) :
      freeMinimum X ℓ p = ⨅ z : S, freeEndpoint X ℓ p z.val :=
    (hd.ciInf' (freeEndpoint_continuous X ℓ p)).symm
  simp_rw [he]
  refine Measurable.iInf (fun z => ?_)
  exact ((continuous_rational_eval unitStep z.val).add continuous_const).measurable

theorem freeEndpoint_sublevel (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R)
    {z : BraidPair} (he : freeEndpoint X ℓ p z ≤ H) :
    z ∈ closedBall (0:BraidSpace) (8*(H+K+R+2)) ×ˢ closedBall (0:BraidSpace) (8*(H+K+R+2)) := by
  have hl := (freeEndpoint_lower h hℓ hp z.1 z.2).trans he
  have hc := startPenalty_nonneg (zero_le_one.trans hℓ) p z.1
  simp only [mem_prod,mem_closedBall,dist_zero_right]
  exact ⟨by linarith only [hl,hc,norm_nonneg z.2],by linarith only [hl,hc,norm_nonneg z.1]⟩

theorem freeMinimum_attained (h : UnitEnvelope X K) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    IsLeast (Set.range (freeEndpoint X ℓ p)) (freeMinimum X ℓ p) := by
  let H := freeEndpoint X ℓ p (p,p)
  let L := closedBall (0:BraidSpace) (8*(H+K+‖p‖+2))
  have hl : IsCompact L := isCompact_closedBall _ _
  have hs : (p,p) ∈ L ×ˢ L := freeEndpoint_sublevel h hℓ le_rfl le_rfl
  obtain ⟨z,_,hz⟩ := (hl.prod hl).exists_isMinOn ⟨_,hs⟩ (freeEndpoint_continuous X ℓ p).continuousOn
  have he (y : BraidPair) : freeEndpoint X ℓ p z ≤ freeEndpoint X ℓ p y := by
    rcases le_total (freeEndpoint X ℓ p y) H with hy|hy
    · exact hz (freeEndpoint_sublevel h hℓ le_rfl hy)
    exact (hz hs).trans hy
  have hh : IsLeast (Set.range (freeEndpoint X ℓ p)) (freeEndpoint X ℓ p z) :=
    ⟨mem_range_self _,by rintro _ ⟨y,rfl⟩; exact he y⟩
  rw [freeMinimum,iInf,hh.csInf_eq]
  exact hh

end FPP3
