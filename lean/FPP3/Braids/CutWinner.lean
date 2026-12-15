module

public import FPP3.Braids.CutTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational cost and slope thresholds for near minimizers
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


def CutWinner (V : RationalField × RationalField) (a u b : ℚ)
    (G : RationalTrajectory → ℝ) (B D τ₀ : ℝ) (w : RationalTrajectory) : Prop :=
  RegularTrack a b w ∧ TracksIn a b B w ∧ ∃ c : ℝ,
  CutAction V a u b w c ∧
  ∀ w' : RationalTrajectory, RegularTrack a b w' → TracksIn a b D w' →
    ∀ c' : ℝ, CutAction V a u b w' c' → c+G w ≤ c'+G w'+τ₀

def cutSpread (a u b : ℚ) (G L₀ : RationalTrajectory → ℝ) (B D τ₀ κ : ℝ) :
    Set (RationalField × RationalField) :=
  ⋃ r : ℚ, ⋃ s : ℚ, (cutTest a u b G D univ r)ᶜ ∩
    (cutTest a u b G B {w | L₀ w ≤ s} (r+τ₀) ∩
      cutTest a u b G B {w | (s:ℝ)+κ ≤ L₀ w} (r+τ₀))

theorem cutSpread_measurable (a u b : ℚ) (hG : Continuous G) (hL : Continuous L₀)
    (B D τ₀ κ : ℝ) :
    MeasurableSet (cutSpread a u b G L₀ B D τ₀ κ) :=
  MeasurableSet.iUnion fun _ => MeasurableSet.iUnion fun _ =>
    (cutTest_measurable _ _ _ hG _ isClosed_univ _).compl.inter
      ((cutTest_measurable _ _ _ hG _ (isClosed_le hL continuous_const) _).inter
        (cutTest_measurable _ _ _ hG _ (isClosed_le continuous_const hL) _))

theorem cutTest_winner (h : V ∉ cutTest a u b G D univ r)
    (ht : V ∈ cutTest a u b G B Y₀ (r+τ₀)) :
    ∃ w ∈ Y₀, CutWinner V a u b G B D τ₀ w := by
  obtain ⟨w,hw,hb,hy,hc⟩ := ht
  refine ⟨w,hy,hw,hb,_,hc,?_⟩
  intro w' hw' hb' c' hc'
  have hr : r < c'+G w' := by
    by_contra! hh
    obtain ⟨d,e,hd,he,hde⟩ := hc'
    exact h ⟨w',hw',hb',mem_univ _,d,e,hd,he,hde.trans (by linarith)⟩
  linarith

theorem cutSpread_winners (h : V ∈ cutSpread a u b G L₀ B D τ₀ κ) :
    ∃ w w', CutWinner V a u b G B D τ₀ w ∧ CutWinner V a u b G B D τ₀ w' ∧
      L₀ w + κ ≤ L₀ w' := by
  obtain ⟨r,h⟩ := mem_iUnion.mp h
  obtain ⟨s,hr,hl,hu⟩ := mem_iUnion.mp h
  obtain ⟨w,hw,hw'⟩ := cutTest_winner hr hl
  obtain ⟨z,hz,hz'⟩ := cutTest_winner hr hu
  exact ⟨w,z,hw',hz',le_trans (add_le_add (show L₀ w ≤ s from hw) le_rfl) hz⟩

end FPP3
