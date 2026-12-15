module

public import FPP3.Braids.StretchField
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translations, shears and time independence in new units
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

theorem preserving_square {E F : Type*} [MeasurableSpace E] [MeasurableSpace F]
    {P : Measure E} {Q : Measure F} {T : E → F} {S : E → E} {U : F → F}
    (ht : MeasurePreserving T P Q) (hs : MeasurePreserving S P P) (hu : Measurable U)
    (hc : ∀ x, U (T x) = T (S x)) : MeasurePreserving U Q Q := by
  refine ⟨hu,?_⟩
  have he : U ∘ T = T ∘ S := funext hc
  rw [← ht.map_eq,Measure.map_map hu ht.measurable,he,← Measure.map_map ht.measurable
    hs.measurable,hs.map_eq]

theorem stretch_translate (hu : 0 < u) (W Q : ℝ) (a : ℚ) (v : BraidSpace) (X : RationalField) :
    translateRational a v (stretchField hu W Q X) =
      stretchField hu W Q (translateRational (u*a) (W • v) X) := by
  funext i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  change stretchField hu W Q X (translateStep a i) (x+v,y+v) = _
  rw [stretchField_eval,stretchField_eval,stretchStep_translate,smul_add,smul_add]
  rfl

theorem stretch_stationary (ht : RationalStationary ν) (hu : 0 < u) (W Q : ℝ) :
    RationalStationary (stretchLaw ν hu W Q) :=
  fun a v => preserving_square (stretch_preserving _ _ _ _) (ht (u*a) (W • v))
    (translateRational_continuous _ _).measurable (stretch_translate hu W Q a v)

theorem stretch_shear_shift (hu : 0 < u) (W t : ℝ) (x v : BraidSpace) :
    W • (x+t • v) = W • x + ((u:ℝ)*t) • ((W/(u:ℝ)) • v) := by
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  rw [smul_add,smul_smul,smul_smul,show ((u:ℝ)*t)*(W/(u:ℝ)) = W*t by field_simp]

theorem stretch_shear (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (v : BraidSpace) (X : RationalField) :
    shearRational v (stretchField hu W Q X) =
      stretchField hu W Q (shearRational ((W/(u:ℝ)) • v) X) := by
  funext i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  rw [shearRational_apply,stretchField_eval,shearRational_apply,add_div]
  change rationalCorrection i (stretchField hu W Q X) (x + stepStart i • v,y + stepEnd i • v) +
      kinetic (stepSize i) x y =
    rationalCorrection (stretchStep hu i) X _ / Q +
      kinetic (stepSize (stretchStep hu i)) (W • x) (W • y) / Q
  rw [stretch_correction hu hW hQ hU,stretch_kinetic hu hW hQ hU]
  simp only [shearPair,stretchStep_start,stretchStep_end,stretch_shear_shift hu W]

theorem stretch_shear_invariant (hs : RationalShearInvariant ν)
    (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q) :
    RationalShearInvariant (stretchLaw ν hu W Q) :=
  fun v => preserving_square (stretch_preserving _ _ _ _) (hs ((W/(u:ℝ)) • v))
    (shearRational_continuous _).measurable (stretch_shear hu hW hQ hU v)


theorem independent_after_map {E F G I : Type*} [MeasurableSpace E] [MeasurableSpace F]
    [MeasurableSpace G] [Fintype I] {P : Measure E} {Q : Measure F} [IsProbabilityMeasure Q]
    {T : E → F} {Z : I → F → G}
    (ht : MeasurePreserving T P Q) (hz : ∀ i, Measurable (Z i))
    (hi : iIndepFun (fun i => Z i ∘ T) P) : iIndepFun Z Q := by
  refine (iIndepFun_iff_map_fun_eq_pi_map (fun i => (hz i).aemeasurable (μ := Q))).mpr ?_
  have hm : Measurable (fun ω i => Z i ω) := .of_eval hz
  rw [← ht.map_eq,Measure.map_map hm ht.measurable]
  have he (i : I) := Measure.map_map (μ := P) (hz i) ht.measurable
  simp only [he]
  exact hi.map_fun_eq_pi_map (fun i => ((hz i).comp ht.measurable).aemeasurable)

theorem stretch_restrict (hu : 0 < u) (W Q s t : ℝ) :
    restrictRational s t ∘ stretchField hu W Q =
    stretchField hu W Q ∘ restrictRational ((u:ℝ)*s) ((u:ℝ)*t) := by
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  funext X i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  have he : (u:ℝ)*s ≤ stepStart (stretchStep hu i) ∧ stepEnd (stretchStep hu i) ≤ (u:ℝ)*t ↔
      s ≤ stepStart i ∧ stepEnd i ≤ t := by
    rw [stretchStep_start,stretchStep_end,mul_le_mul_iff_right₀ hu',mul_le_mul_iff_right₀ hu']
  simp only [Function.comp_apply,stretchField_eval]
  by_cases hh : s ≤ stepStart i ∧ stepEnd i ≤ t
  · rw [restrictRational_eq hh.1 hh.2,restrictRational_eq (he.mpr hh).1 (he.mpr hh).2,
      stretchField_eval]
  · rw [restrictRational_zero hh,restrictRational_zero (mt he.mp hh)]
    exact (zero_div _).symm

theorem stretch_independent (hi : RationalIndependent ν) (hu : 0 < u) (W Q : ℝ) :
    RationalIndependent (stretchLaw ν hu W Q) := by
  intro I _ α β hd
  refine independent_after_map (stretch_preserving ν hu W Q)
    (fun i => (restrictRational_continuous (α i) (β i)).measurable) ?_
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  have hh : Pairwise (Function.onFun Disjoint fun i =>
      Ioo ((u:ℝ)*α i) ((u:ℝ)*β i)) := by
    intro i j hij
    apply disjoint_left.mpr
    intro x hx hy
    have he (k : I) (h : x ∈ Ioo ((u:ℝ)*α k) ((u:ℝ)*β k)) :
        x / (u:ℝ) ∈ Ioo (α k) (β k) := by
      exact ⟨(lt_div_iff₀ hu').mpr (by rw [mul_comm]; exact h.1),
        (div_lt_iff₀ hu').mpr (by rw [mul_comm]; exact h.2)⟩
    exact disjoint_left.mp (hd hij) (he i hx) (he j hy)
  simp only [stretch_restrict]
  exact (hi I _ _ hh).comp (fun _ => stretchField hu W Q)
    (fun _ => (stretchField_continuous hu W Q).measurable)

end FPP3
