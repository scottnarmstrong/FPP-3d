module

public import FPP3.Braids.DetourTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The unchanged law eliminates a union over all successful blocks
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
variable {G₀ : PieceRow N m} {v₁ : Fin N → ℕ → BraidSpace}

theorem detour_bound (hν : ScaledModel ν ρ) (hm : 0 < m) (hτ : LargeBlocks τ N)
    (S : Finset (Fin m)) (H D : ℝ) :
    (fieldPairLaw ν).real (cheapDetour τ N S H D) ≤
      (ν : Measure RationalField).real (endpointDiscount (τ 0) (τ N) H D) := by
  have hc := (commonRows_law hν.2.2.2.1 hm hτ S).measure_preimage
    (discountedPieces_measurable τ N m H D).nullMeasurableSet
  have hh := (pieceRows_law hν.2.2.2.1 hm hτ).measure_preimage
    (discountedPieces_measurable τ N m H D).nullMeasurableSet
  rw [cheapDetour_eq,measureReal_def,hc,← hh]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact discountedPieces_discount hX.1 hm hτ

def anyDetour (τ : ℕ → ℚ) (N m : ℕ) (H D : ℝ) : Set (RationalField × RationalField) :=
  ⋃ S : Finset (Fin m), cheapDetour τ N S H D ∪ Prod.swap ⁻¹' cheapDetour τ N S H D

theorem anyDetour_bound (hν : ScaledModel ν ρ) (hm : 0 < m) (hτ : LargeBlocks τ N)
    (H D : ℝ) :
    (fieldPairLaw ν).real (anyDetour τ N m H D) ≤
      2^m * (2*(ν : Measure RationalField).real (endpointDiscount (τ 0) (τ N) H D)) := by
  have hp : MeasurePreserving Prod.swap (fieldPairLaw ν) (fieldPairLaw ν) :=
    Measure.measurePreserving_swap
  have he : (2:ℝ)^m = (Fintype.card (Finset (Fin m)) : ℝ) := by
    rw [Fintype.card_finset,Fintype.card_fin]
    push_cast
    rfl
  rw [he]
  refine finite_failure_union (Subset.refl _) ?_
  intro S
  have hh := detour_bound hν hm hτ S H D
  rw [two_mul]
  exact (measureReal_union_le _ _).trans (add_le_add hh
    ((ENNReal.toReal_mono (measure_ne_top _ _) (hp.measure_preimage_le _)).trans hh))

theorem pair_projection_failure {A : Set RationalField} (ν : ProbabilityMeasure RationalField) :
    (fieldPairLaw ν).real (Prod.fst ⁻¹' A ∪ Prod.snd ⁻¹' A) ≤
      2*(ν : Measure RationalField).real A := by
  have h₁ : MeasurePreserving Prod.fst (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_fst
  have h₂ : MeasurePreserving Prod.snd (fieldPairLaw ν) (ν : Measure RationalField) :=
    measurePreserving_snd
  rw [two_mul]
  exact (measureReal_union_le _ _).trans (add_le_add
    (ENNReal.toReal_mono (measure_ne_top _ _) (h₁.measure_preimage_le _))
    (ENNReal.toReal_mono (measure_ne_top _ _) (h₂.measure_preimage_le _)))

end FPP3
