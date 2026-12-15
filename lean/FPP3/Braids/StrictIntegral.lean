module

public import FPP3.Braids.StrictLag
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed identity with equality assigned zero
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


theorem TangentBound.strict_integral [IsProbabilityMeasure P] (hu : TangentBound P L U J H)
    (hv : TangentBound P L V D₀ K) (hl : CoupledShifts P L)
    (hi : MemLp U 2 P) (hj : MemLp V 2 P) (hd : MemLp D₀ 2 P)
    (hh : ∀ᵐ x ∂P, |U x-V x| ≤ M) :
    (∫ c in Icc (-M) M, ∫ x, strictLag U V J D₀ c x ∂P) =
      2 * ∫ x, U x * D₀ x ∂P := by
  refine Eq.trans ?_ (hu.signed_integral hv hl hi hj hd hh)
  exact integral_congr_ae (ae_restrict_of_ae
    ((strictLag_eq (P := P) hu.2.1 hv.2.1 J D₀).mono fun _ hc => integral_congr_ae hc))

theorem strictLag_integrable [IsProbabilityMeasure P] (hu : Measurable U) (hv : Measurable V)
    (hj : Measurable J) (hd : Measurable D₀) (hi : Integrable J P) (hi' : Integrable D₀ P) (M : ℝ) :
    Integrable (Function.uncurry (strictLag U V J D₀))
      ((volume.restrict (Icc (-M) M)).prod P) := by
  refine ((hi.abs.add hi'.abs).comp_snd _).mono'
    (strictLag_joint hu hv hj hd).aestronglyMeasurable (ae_of_all _ ?_)
  intro z
  rw [Real.norm_eq_abs]
  exact strictLag_abs _ _ _ _ _ _

noncomputable def strictHat (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace)
    (P₀ P₁ : RationalField → RationalTrajectory) :=
  strictLag (fun X => freeMinimum X ℓ 0) (fun X => freeMinimum X ℓ p)
    (fun X => hatDot N j ℓ 0 e₀ (P₀ X)) (fun X => hatDot N j ℓ p e₀ (P₁ X))

theorem strict_hat_integral {P₁ : RationalField → RationalTrajectory}
    (hw : Optimum ν ℓ 0 P₀) (hw' : Optimum ν ℓ p P₁) (hν : InterpolatedLimit ν)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hj : j ≤ N) :
    (∫ c in Icc (-(ℓ*‖p‖)) (ℓ*‖p‖), ∫ X, strictHat N j ℓ p e₀ P₀ P₁ c X
      ∂(ν : Measure RationalField)) = 2 * hatMoment ν N j ℓ p e₀ P₁ := by
  refine (hw.tangent hν hℓ he hN hj).strict_integral (hw'.tangent hν hℓ he hN hj)
    (coupled_hats hν hN hj e₀) (freeMinimum_memLp hν hℓ 0) (freeMinimum_memLp hν hℓ p)
    (hw'.hat_memLp hν hℓ he hN j) ?_
  filter_upwards [hν.unit_budget] with X hX
  simpa only [dist_zero_left] using freeMinimum_lipschitz hX hℓ 0 p

end FPP3
