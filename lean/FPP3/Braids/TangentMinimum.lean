module

public import FPP3.Braids.CoupledTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Taking minima and fixing an exterior event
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem TangentBound.choose (h : TangentBound P L V D₀ K) (h' : TangentBound P L U J H)
    [DecidablePred (· ∈ A)] (hm : MeasurableSet A)
    (hy : ∀ x ∈ A, V x ≤ U x) (hn : ∀ x ∉ A, U x ≤ V x) :
    TangentBound P L (fun x => min (V x) (U x)) (A.piecewise D₀ J) (max K H) := by
  obtain ⟨hK,hv,hd,hi,hj,G,hg,hh⟩ := h
  obtain ⟨_,hu,hj',hi',hk,G',hg',hh'⟩ := h'
  refine ⟨hK.trans (le_max_left _ _),hv.min hu,hd.piecewise hm hj',hi.inf hi',
    Integrable.piecewise hm hj.integrableOn hk.integrableOn,
    fun x => G x ∧ G' x,hg.and hg',?_⟩
  intro x y hx hy' θ hl
  dsimp only
  by_cases ha : x ∈ A
  · rw [piecewise_eq_of_mem A D₀ J ha,min_eq_left (hy x ha)]
    refine (sub_le_sub (min_le_left _ _) le_rfl).trans ((hh x y hx.1 hy'.1 θ hl).trans ?_)
    exact add_le_add le_rfl (div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_right (le_max_left _ _) (sq_nonneg _)) (by norm_num))
  rw [piecewise_eq_of_notMem A D₀ J ha,min_eq_right (hn x ha)]
  refine (sub_le_sub (min_le_right _ _) le_rfl).trans ((hh' x y hx.2 hy'.2 θ hl).trans ?_)
  exact add_le_add le_rfl (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_max_right _ _) (sq_nonneg _)) (by norm_num))

theorem TangentBound.indicator (h : TangentBound P L V D₀ K) (ha : ShiftEvent L A) :
    TangentBound P L (A.indicator V) (A.indicator D₀) K := by
  obtain ⟨hK,hv,hd,hi,hj,G,hg,hh⟩ := h
  refine ⟨hK,hv.indicator ha.1,hd.indicator ha.1,hi.indicator ha.1,hj.indicator ha.1,G,hg,?_⟩
  intro x y hx hy θ hl
  by_cases hm : x ∈ A
  · rw [indicator_of_mem hm,indicator_of_mem hm,indicator_of_mem ((ha.2 θ x y hl).mp hm)]
    exact hh x y hx hy θ hl
  rw [indicator_of_notMem hm,indicator_of_notMem hm,
    indicator_of_notMem (mt (ha.2 θ x y hl).mpr hm),sub_self,mul_zero,zero_add]
  positivity

theorem TangentBound.fixed (hm : Measurable U) (hi : Integrable U P) (hu : ShiftFixed L U) :
    TangentBound P L U (fun _ => 0) 0 := by
  refine ⟨le_rfl,hm,measurable_const,hi,integrable_zero _ _ _,fun _ => True,
    ae_of_all _ (fun _ => trivial),?_⟩
  intro x y _ _ θ hl
  rw [hu θ x y hl]
  simp

end FPP3
