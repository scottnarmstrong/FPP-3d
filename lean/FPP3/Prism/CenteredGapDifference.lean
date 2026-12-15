module

public import FPP3.Prism.GapAveraging
public import FPP3.Prism.CosineComparison
public import FPP3.Prism.HalfBridgeGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Centering and subtraction of bounded tests
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}
variable {M L θ α t n : ℝ} {j k : ℕ}
variable {H : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    {g : WhiteNoiseConfig (Pt 2) → ι → ℝ} {τ : ℝ}
variable {V : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ι → ℝ}
    {v : WhiteNoiseConfig (Pt 2) → ι → ℝ}


theorem measurable_curry_comp {Ω X Y Z : Type*}
    [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace Z]
    {F : X → Y → Z} {g : Ω → X} (hf : Measurable (Function.uncurry F)) (hg : Measurable g) :
    Measurable (Function.uncurry (fun w => F (g w))) :=
  hf.comp ((hg.comp measurable_fst).prodMk measurable_snd)

theorem centered_gap_subtract [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) {F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    (hm : Measurable (Function.uncurry H)) (hb : ∀ w x, |H w x| ≤ M)
    (hf : Measurable (Function.uncurry F)) (hd : ∀ w x, |F w x| ≤ L) :
    (∫ w, innovationGap U C A p q w (fun x => H w x - F w x -
      ∫ y, H w y - F w y ∂normalVector ι) ∂μ) =
      (∫ w, innovationGap U C A p q w (H w) ∂μ) -
      (∫ w, innovationGap U C A p q w (F w) ∂μ) := by
  have hi := bounded_innovationGap_integrable (P := μ) U C A p hq measurable_id hm hb
  have hj := bounded_innovationGap_integrable (P := μ) U C A p hq measurable_id hf hd
  refine Eq.trans ?_ (integral_sub hi hj)
  refine integral_congr_ae (ae_of_all _ fun w => ?_)
  have h1 : Integrable (H w) (normalVector ι) :=
    bounded_integrable_real (hm.comp measurable_prodMk_left) (hb w)
  have h2 : Integrable (F w) (normalVector ι) :=
    bounded_integrable_real (hf.comp measurable_prodMk_left) (hd w)
  have h3 : Integrable (fun x => H w x - F w x) (normalVector ι) := h1.sub h2
  have hu := terminalLikelihood_unit U C A p hq w
  dsimp only [innovationGap,id]
  rw [likelihoodGap_sub hu h3 (integrable_const _),likelihoodGap_const_right,sub_zero,
    likelihoodGap_sub hu h1 h2]

theorem averaged_gap_subtract [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hg : Measurable g) (hv : Measurable (Function.uncurry V))
    {Y : (ι → ℝ) → (ι → ℝ) → ℝ}
    (hy : Measurable (Function.uncurry Y)) (hb' : ∀ a x, |Y a x| ≤ M) :
    (∫ w, innovationGap U C A p q w (fun x => Y (g w) x - (∫ y, Y (V w y) x ∂normalVector ι) -
      ∫ z, Y (g w) z - (∫ y, Y (V w y) z ∂normalVector ι) ∂normalVector ι) ∂μ) =
      (∫ w, innovationGap U C A p q w (Y (g w)) ∂μ) -
      (∫ w, innovationGap U C A p q w (fun x => ∫ y, Y (V w y) x ∂normalVector ι) ∂μ) := by
  have he : Measurable (Function.uncurry (fun w => Y (g w))) :=
    measurable_curry_comp hy hg
  have hh : Measurable (fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) × (ι → ℝ) =>
      Y (V z.1.1 z.2) z.1.2) :=
    measurable_pair_evaluation hy
      (measurable_pair_evaluation hv measurable_fst.fst measurable_snd) measurable_fst.snd
  have hm : Measurable (Function.uncurry (fun w x => ∫ y, Y (V w y) x ∂normalVector ι)) :=
    hh.stronglyMeasurable.integral_prod_right'.measurable
  have hb (w x) : |∫ y, Y (V w y) x ∂normalVector ι| ≤ M :=
    auxiliary_mean_bound (normalVector ι) (hh.comp (measurable_prodMk_left (x := (w,x))))
      (fun _ => hb' _ _)
  exact centered_gap_subtract U C A p hq he
    (fun _ _ => hb' _ _) hm hb

theorem centeredComparison_gap_eq [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hg : Measurable g) (hv : Measurable (Function.uncurry V))
    (τ t : ℝ) :
    (∫ w, innovationGap U C A p q w (centeredComparison τ t (g w) (V w)) ∂μ) =
      (∫ w, innovationGap U C A p q w (smoothedCosine τ t (g w)) ∂μ) -
      (∫ w, innovationGap U C A p q w (fun x => ∫ y, smoothedCosine τ t (V w y) x ∂normalVector ι) ∂μ) := by
  exact averaged_gap_subtract U C A p hq hg hv
    (measurable_smoothedCosine τ t) (smoothedCosine_bound τ t)

end FPP3
