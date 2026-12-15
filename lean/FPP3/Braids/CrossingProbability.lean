module

public import FPP3.Braids.CrossingTransport
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lower bounds for translated and rescaled crossing probabilities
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

theorem translate_crossing (ha : 0 < a) (hX : GlobalEnvelope X)
    (ht : GlobalEnvelope (translateRational o 0 X))
    (h : translateRational o 0 X ∈ ballCrossing 0 a B D) :
    X ∈ ballCrossing o (a+o) B D := by
  let g (t : ℚ) := t-o
  have hg : StrictMono g := fun _ _ ht => sub_lt_sub_right ht o
  have he : o ≤ a+o := le_add_of_nonneg_left ha.le
  have hs : translateRational o 0 X ∈ ballCrossing (g o) (g (a+o)) B D := by
    simpa only [g,sub_self,add_sub_cancel_right] using h
  have hh : ∀ l m : ℚ, ∀ h : l < m, ∀ x y : BraidSpace,
      X (rationalStep l m h) ((1:ℝ) • x,(1:ℝ) • y) =
        1 * translateRational o 0 X (rationalStep (g l) (g m) (hg h)) (x,y) := by
    intro l m hlm x y
    have hu : translateStep o (rationalStep (g l) (g m) (hg hlm)) = rationalStep l m hlm := by
      apply Subtype.ext
      exact Prod.ext (sub_add_cancel _ _) (sub_add_cancel _ _)
    simp only [one_smul,one_mul,translateRational,hu,ContinuousMap.comp_apply,translatePair,
      ContinuousMap.coe_mk,add_zero]
  simpa only [one_mul] using crossing_transport hg he hX ht zero_le_one zero_le_one hh hs

theorem translate_crossing_prob (hν : ScaledModel ν ρ)
    (ha : 0 < a) (o : ℚ) (B D : ℝ) :
    (ν : Measure RationalField).real (ballCrossing 0 a B D) ≤
      (ν : Measure RationalField).real (ballCrossing o (a+o) B D) := by
  have h := hν.2.1 o 0
  rw [measureReal_def,← h.measure_preimage (ballCrossing_measurable ha B D).nullMeasurableSet]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1,h.quasiMeasurePreserving.ae hν.1] with X hX ht
  exact translate_crossing ha hX.2.1 ht.2.1

theorem stretch_crossing_prob (hν : ScaledModel ν ρ)
    (ha : 0 < a) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (a:ℝ)*Q)
    (hB : W*B ≤ R) (hD : Q*D ≤ K) :
    (stretchLaw ν ha W Q : Measure RationalField).real (ballCrossing 0 1 B D) ≤
      (ν : Measure RationalField).real (ballCrossing 0 a R K) := by
  rw [measureReal_def,stretchLaw_apply ν ha hW hQ]
  refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  exact fun h => ballCrossing_mono hX.2.1 ha.le hB hD (stretch_crossing ha hW hQ hU hX h)

theorem ballCrossing_prob_mono (hν : ScaledModel ν ρ)
    (hab : a ≤ b) (hB : B ≤ R) (hD : D ≤ K) :
    (ν : Measure RationalField).real (ballCrossing a b B D) ≤
      (ν : Measure RationalField).real (ballCrossing a b R K) :=
  ENNReal.toReal_mono (measure_ne_top _ _)
    (measure_mono_ae (hν.1.mono fun _ hX => ballCrossing_mono hX.2.1 hab hB hD))

end FPP3
