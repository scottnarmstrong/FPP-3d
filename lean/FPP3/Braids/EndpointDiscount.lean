module

public import FPP3.Braids.PowerModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounding the discounted endpoint event in the original coordinates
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
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}
variable {k₀ : BraidLabel} {ℓ : Fin N → BraidLabel} {M : ℝ} {D₀ : Fin N → ℝ}
variable {S₀ : Finset (Fin m)} {v₀ : ℕ → BraidSpace}
variable {p₀ : ℚ → ℝ} {w' : RationalTrajectory}
variable {f g : ℝ → ℝ}

theorem endpointDiscount_cell (hab : a < b) (h : X ∈ endpointDiscount a b H D) :
    -D ≤ cellMaximum (rationalStep a b hab) 0 0 H X := by
  obtain ⟨x,y,hx,hy,hc⟩ := h
  have he : (0:ℝ) < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  rw [rationalCost_apply _ hab] at hc
  refine le_trans ?_ (le_cellMaximum _ _ (by rw [dist_zero_right]; exact hx)
    (by rw [dist_zero_right]; exact hy))
  refine le_trans ?_ (neg_le_abs _)
  change -D ≤ -(X (rationalStep a b hab) (x,y) - kinetic ((b:ℝ)-a) x y)
  linarith only [hc,kinetic_nonneg he x y]

theorem endpointDiscount_tail (hab : a < b)
    (h : CellBound ν (rationalStep a b hab) H 1 K) (D : ℝ) :
    (ν : Measure RationalField).real (endpointDiscount a b H D) ≤ K * exp D := by
  have he := h 0 0
  unfold expCell at he
  simp only [one_mul] at he
  exact (measureReal_mono (fun _ hx => endpointDiscount_cell hab hx)).trans
    ((tail_of_exponential he (-D)).trans_eq (by rw [neg_neg]))

theorem stretch_discount (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hab : a < b) (h : stretchField hu W Q X ∈ endpointDiscount (a/u) (b/u) (H/W) D) :
    X ∈ endpointDiscount a b H (Q*D) := by
  obtain ⟨x,y,hx,hy,hc⟩ := h
  have hf (z : BraidSpace) (hz : ‖z‖ ≤ H/W) : ‖W • z‖ ≤ H := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos hW,mul_comm]
    exact (le_div_iff₀ hW).mp hz
  let hi := div_lt_div_of_pos_right hab hu
  have he : stretchStep hu (rationalStep (a/u) (b/u) hi) = rationalStep a b hab :=
    Subtype.ext (Prod.ext (mul_div_cancel₀ _ hu.ne') (mul_div_cancel₀ _ hu.ne'))
  rw [rationalCost_apply _ hi,stretchField_eval,he] at hc
  refine ⟨_,_,hf x hx,hf y hy,?_⟩
  rw [rationalCost_apply _ hab,mul_comm Q]
  exact (div_lt_iff₀ hQ).mp hc

theorem stretched_discount_tail (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hab : a < b) (h : CellBound ν (rationalStep a b hab) H 1 K) (D : ℝ) :
    (stretchLaw ν hu W Q : Measure RationalField).real
      (endpointDiscount (a/u) (b/u) (H/W) D) ≤ K * exp (Q*D) := by
  rw [measureReal_def,stretchLaw_apply ν hu hW hQ]
  exact (measureReal_mono (fun _ hx => stretch_discount hu hW hQ hab hx)).trans
    (endpointDiscount_tail hab h _)

end FPP3
