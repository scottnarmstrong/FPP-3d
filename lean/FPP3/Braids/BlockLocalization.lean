module

public import FPP3.Braids.BlockEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time-local tests and confinement about the initial cube center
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
variable {η : ℝ} {i₀ : RationalStep}
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.Arrays
variable {k₀ k₁ k₂ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ}
variable {D₀ : Fin N → ℝ} {p₀ : ℚ → ℝ}

theorem translate_spatial_eval (i : RationalStep) (p x y : BraidSpace) (X : RationalField) :
    translateRational 0 p X i (x,y) = X i (x+p,y+p) := by
  have hh : translateStep 0 i = i := Subtype.ext (Prod.ext (add_zero _) (add_zero _))
  simp [translateRational,hh,translatePair]

theorem LinearEnvelope.restrict_time (h : LinearEnvelope (translateRational 0 p X) a b K) :
    LinearEnvelope (translateRational 0 p (restrictRational a b X)) a b K := by
  intro d e hd hde he x y
  have hh := h d e hd hde he x y
  have hl : (a:ℝ) ≤ stepStart (rationalStep d e hde) :=
    show (a:ℝ) ≤ d by exact_mod_cast hd
  have hr : stepEnd (rationalStep d e hde) ≤ (b:ℝ) :=
    show (e:ℝ) ≤ b by exact_mod_cast he
  rw [rationalError,rationalCost_apply _ hde,translate_spatial_eval,restrictRational_eq hl hr]
  rwa [rationalError,rationalCost_apply _ hde,translate_spatial_eval] at hh

theorem spatial_action_restrict (hab : a ≤ b) (p : BraidSpace)
    (hw : ActionLe X w (Icc a b) a b D) :
    ActionLe (translateRational 0 p (restrictRational a b X))
      (fun t => w t-p) (Icc a b) a b D := by
  obtain ⟨q,hq,hq'⟩ := (actionLe_interval_iff hab).mp hw
  refine actionLe_of_budget ⟨q,hq,?_⟩
  intro d hd e he hde
  have hl : (a:ℝ) ≤ stepStart (rationalStep d e hde) :=
    show (a:ℝ) ≤ d by exact_mod_cast hd.1
  have hr : stepEnd (rationalStep d e hde) ≤ (b:ℝ) :=
    show (e:ℝ) ≤ b by exact_mod_cast he.2
  change translateRational 0 p (restrictRational a b X) _ (w d-p,w e-p) ≤ q e-q d
  rw [translate_spatial_eval,sub_add_cancel,sub_add_cancel,restrictRational_eq hl hr]
  exact hq' d hd e he hde

theorem localized_block (hK : 0 ≤ K) (ht : (b:ℝ)-a ≤ 4)
    (hl : LinearEnvelope (translateRational 0 p (restrictRational a b X)) a b K)
    (hw : ActionLe X w (Icc a b) a b D) (hx : dist (w a) p ≤ 1) (hD : |D| ≤ B)
    (hu : u ∈ Icc a b) :
    dist (w u) p ≤ confinementRadius 4 K 1 B := by
  rw [dist_eq_norm] at hx ⊢
  have hf := action_confinement (w := fun t => w t-p) hl hK (by norm_num) ht hu hx
    (spatial_action_restrict (hu.1.trans hu.2) p hw)
  refine hf.trans ?_
  unfold confinementRadius
  linarith only [hD,le_abs_self B]

end FPP3
