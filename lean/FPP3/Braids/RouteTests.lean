module

public import FPP3.Braids.RowRoutes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurability and restriction of routes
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

theorem rowRoute_measurable (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (hY : ∀ i, ∀ A : Set RationalField, MeasurableSet[spatialActionInfo E] A →
      MeasurableSet (Y₀ i ⁻¹' A)) (D : ℝ) :
    MeasurableSet {ω | rowRoute τ E L D (fun i => Y₀ i ω)} := by
  have he : {ω | rowRoute τ E L D (fun i => Y₀ i ω)} =
      ⋃ (c : Fin N → ℚ) (J : Fin N → ℕ) (_ : (∑ i, (c i : ℝ)) < D),
        windowRoutes τ E L J (fun i => c i) Y₀ := by
    ext ω
    simp only [mem_ofPred_eq,rowRoute_iff Y₀,mem_iUnion,exists_prop]
  rw [he]
  exact MeasurableSet.iUnion fun _ => MeasurableSet.iUnion fun _ =>
    MeasurableSet.iUnion fun _ => windowRoutes_measurable hE hL hτ hY _ _

theorem rowRoute_borel (hE : IsCompact E) (hL : IsClosed L)
    (hτ : StrictMono τ) (N : ℕ) (D : ℝ) :
    MeasurableSet {F : Fin N → RationalField | rowRoute τ E L D F} :=
  rowRoute_measurable hE hL hτ (Y₀ := fun i (F : Fin N → RationalField) => F i)
    (fun i _ h => measurable_pi_apply i (spatialActionInfo_le E _ h)) D

theorem confinedCrossing_restrict (hs : s ≤ (a:ℝ)) (ht : (b:ℝ) ≤ t) :
    restrictRational s t X ∈ confinedCrossing E a b x y D ↔
      X ∈ confinedCrossing E a b x y D := by
  change X ∈ restrictRational s t ⁻¹' windowHit _ _ _ _ _ ↔ _
  rw [windowHit_restrict hs ht]
  rfl

theorem rowRoute_restrict (hs : s ≤ (τ 0:ℝ)) (ht : (τ N:ℝ) ≤ t) (hτ : StrictMono τ) :
    rowRoute τ E L D (fun i => restrictRational s t (F i)) ↔ rowRoute τ E L D F := by
  unfold rowRoute
  refine exists_congr fun w => exists_congr fun c => ?_
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun i => ?_
  exact confinedCrossing_restrict (hs.trans (by exact_mod_cast hτ.monotone (Nat.zero_le i.val)))
    ((show (τ (i.val+1):ℝ) ≤ τ N by exact_mod_cast hτ.monotone i.isLt).trans ht)

theorem rowRoute_time_rows (τ : ℕ → ℚ) (E : Set BraidSpace) (L : Set BraidPair)
    (D : ℝ) (F : Fin N → RationalField) :
    rowRoute τ E L D (fun i => timeRows τ N (F i) i) ↔ rowRoute τ E L D F := by
  unfold rowRoute
  exact exists_congr fun _ => exists_congr fun _ => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun _ =>
      confinedCrossing_restrict le_rfl le_rfl

end FPP3
