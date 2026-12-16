module

public import FPP3.Directed.Reversible
public import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
public import Mathlib.MeasureTheory.Measure.DiracProba
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Rescaling a field in law with varying parameters
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ρ w u v h : ℝ} {X : RealField}

noncomputable def dilateChord (ht : 0 < t) (w : ℝ) : C(RealChord,RealChord) :=
  ⟨fun z => ⟨((t*z.val.1.1,w • z.val.1.2),(t*z.val.2.1,w • z.val.2.2)),
    mul_lt_mul_of_pos_left z.property ht⟩,
    ((((continuous_const (y := t)).mul continuous_subtype_val.fst.fst).prodMk
      ((continuous_const (y := w)).smul continuous_subtype_val.fst.snd)).prodMk
      (((continuous_const (y := t)).mul continuous_subtype_val.snd.fst).prodMk
        ((continuous_const (y := w)).smul continuous_subtype_val.snd.snd))).subtype_mk _⟩

noncomputable def dilate (ht : 0 < t) (w u : ℝ) (X : RealField) : RealField :=
  u • X.comp (dilateChord ht w)

theorem dilate_continuous (ht : 0 < t) (w u : ℝ) : Continuous (dilate ht w u) :=
  (continuous_const (y := u)).smul (ContinuousMap.continuous_precomp _)

theorem dilate_joint (ht : 0 < t) :
    Continuous (fun z : (ℝ × ℝ) × RealField => dilate ht z.1.1 z.1.2 z.2) := by
  let Z := ((ℝ × ℝ) × RealField) × RealChord
  let F : C(Z,ℝ) :=
    ⟨fun z => z.1.1.2 * (z.1.2 (dilateChord ht z.1.1.1 z.2)),by
      have hw : Continuous (fun z : Z => z.1.1.1) := continuous_fst.fst.fst
      have hg : Continuous (fun z : Z => z.2.val) := continuous_subtype_val.comp continuous_snd
      have hc : Continuous (fun z : Z => dilateChord ht z.1.1.1 z.2) :=
        ((((continuous_const (y := t)).mul hg.fst.fst).prodMk (hw.smul hg.fst.snd)).prodMk
          (((continuous_const (y := t)).mul hg.snd.fst).prodMk (hw.smul hg.snd.snd))).subtype_mk _
      exact continuous_fst.fst.snd.mul
        (continuous_eval.comp (continuous_fst.snd.prodMk hc))⟩
  exact F.curry.continuous

theorem point_prod_map (p : ℝ × ℝ) (ν : ProbabilityMeasure RealField)
    (F : (ℝ × ℝ) × RealField → RealField) (hf : Continuous F) :
    ((diracProba p).prod ν).map F = ν.map (fun X => F (p,X)) := by
  apply ProbabilityMeasure.toMeasure_injective
  simp only [ProbabilityMeasure.toMeasure_map,ProbabilityMeasure.toMeasure_prod]
  change ((Measure.dirac p).prod (ν : Measure RealField)).map F = _
  rw [Measure.dirac_prod,Measure.map_map hf.measurable measurable_prodMk_left]
  rfl

theorem tendsto_dilate (ht : 0 < t) {W U : ℕ → ℝ}
    {Q : ℕ → ProbabilityMeasure RealField}
    (hw : Tendsto W atTop (𝓝 w)) (hu : Tendsto U atTop (𝓝 u))
    (hQ : Tendsto Q atTop (𝓝 ν)) :
    Tendsto (fun j => (Q j).map (dilate ht (W j) (U j))) atTop (𝓝 (ν.map (dilate ht w u))) := by
  have hp := continuous_diracProba.continuousAt.tendsto.comp (hw.prodMk_nhds hu)
  have hc := ProbabilityMeasure.continuous_prod.continuousAt.tendsto.comp
    (hp.prodMk_nhds hQ)
  have hf := dilate_joint ht
  have hl := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hc hf
  simp only [Function.comp_def,point_prod_map _ _ _ hf] at hl
  exact hl

end FPP3
