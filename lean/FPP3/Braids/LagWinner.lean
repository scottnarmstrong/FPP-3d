module

public import FPP3.Braids.HatCentering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The fixed-lag derivative identity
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem TangentBound.lag [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K) (c : ℝ) :
    TangentBound P L (fun x => V x + c) D₀ K := by
  obtain ⟨hK,hv,hd,hi,hj,G,hg,hh⟩ := h
  refine ⟨hK,hv.add measurable_const,hd,hi.add (integrable_const c),hj,G,hg,?_⟩
  intro x y hx hy θ hl
  simpa only [add_sub_add_right_eq_sub] using hh x y hx hy θ hl

noncomputable def lagWinner (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) : ℝ :=
  if c < U x - V x then D₀ x else J x

noncomputable def signedLag (U V J D₀ : Ω → ℝ) (c : ℝ) (x : Ω) : ℝ :=
  if c < U x - V x then D₀ x else -J x

noncomputable def lagGain (U V D₀ : Ω → ℝ) (c : ℝ) (x : Ω) : ℝ :=
  if c < U x - V x then D₀ x else 0

theorem TangentBound.lag_min [IsProbabilityMeasure P] (hu : TangentBound P L U J H)
    (hv : TangentBound P L V D₀ K) (c : ℝ) :
    TangentBound P L (fun x => min (V x + c) (U x)) (lagWinner U V J D₀ c) (max K H) := by
  classical
  have hm : MeasurableSet {x | c < U x - V x} :=
    measurableSet_lt measurable_const (hu.2.1.sub hv.2.1)
  have he : lagWinner U V J D₀ c = {x | c < U x - V x}.piecewise D₀ J := by
    funext x
    simp only [lagWinner,piecewise,mem_ofPred_eq]
  rw [he]
  refine (hv.lag c).choose hu hm ?_ ?_
  · intro x hx
    change c < U x - V x at hx
    linarith
  intro x hx
  change ¬c < U x - V x at hx
  linarith

theorem lagGain_integrable (hu : Measurable U) (hv : Measurable V) (hd : Integrable D₀ P) (c : ℝ) :
    Integrable (lagGain U V D₀ c) P := by
  have hm : MeasurableSet {x | c < U x - V x} :=
    measurableSet_lt measurable_const (hu.sub hv)
  have he : lagGain U V D₀ c = {x | c < U x - V x}.indicator D₀ := by
    funext x
    simp only [lagGain,indicator,mem_ofPred_eq]
  rw [he]
  exact hd.indicator hm

theorem TangentBound.signed_mean [IsProbabilityMeasure P] (hu : TangentBound P L U J H)
    (hv : TangentBound P L V D₀ K) (hl : CoupledShifts P L) (c : ℝ) :
    (∫ x, signedLag U V J D₀ c x ∂P) = 2 * ∫ x, lagGain U V D₀ c x ∂P := by
  have hh := hu.lag_min hv c
  have hi := lagGain_integrable hu.2.1 hv.2.1 hv.2.2.2.2.1 c
  have he (x : Ω) : signedLag U V J D₀ c x =
      2 * lagGain U V D₀ c x - lagWinner U V J D₀ c x := by
    unfold signedLag lagGain lagWinner
    split <;> ring
  simp_rw [he]
  rw [integral_sub (hi.const_mul 2) hh.2.2.2.2.1,integral_const_mul,hh.mean hl,sub_zero]

end FPP3
