module

public import FPP3.Prism.LiftedMark
public import FPP3.Prism.PrefixMark
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact pairing against the bridge mark
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper IsotropicVariance.Infra.WhiteNoiseProps
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
variable {t n : ℝ} {m j k : ℕ}
variable {β : Type*} {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β} {d : β}
  {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {M R : ℝ} {J : Finset ι}
variable {Γ : Type*} [mΓ : MeasurableSpace Γ] {P : Measure Γ} [IsProbabilityMeasure P]

theorem measurable_parametric_drop {Ω X Y : Type*}
    [MeasurableSpace Ω] [MeasurableSpace X] [MeasurableSpace Y]
    {f : Ω → X → Y} (hf : Measurable (Function.uncurry f)) :
    Measurable (fun z : (Ω × Γ) × X => f z.1.1 z.2) :=
  hf.comp (measurable_fst.fst.prodMk measurable_snd)

theorem integrated_bridgeMark [IsProbabilityMeasure μ] (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) {H : WhiteNoiseConfig (Pt 2) → ℝ}
    (hh : Measurable H) (hH : ∀ x, |H x| ≤ M)
    {G : (WhiteNoiseConfig (Pt 2) × Γ) → ℝ} (hg : Measurable G) (hG : ∀ z, |G z| ≤ R) :
    (∫ z, terminalLikelihood U C A p q z.1.1 z.2 * H (bridgeNoise U C A p z.1.1 z.2) * G z.1 ∂((μ.prod P).prod (normalVector ι))) =
      ∫ z, bridgeLikelihood U C A p q z.1 * bridgeMark U C A p q H z.1 * G z ∂(μ.prod P) := by
  have he : Measurable (fun z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) => (bridgeNoise U C A p z.1.1 z.2)) :=
    measurable_parametric_drop (measurable_bridgeNoise U C A p)
  have hi : Integrable (fun z : ((WhiteNoiseConfig (Pt 2) × Γ) × (ι → ℝ)) =>
      terminalLikelihood U C A p q z.1.1 z.2 * H (bridgeNoise U C A p z.1.1 z.2) * G z.1) ((μ.prod P).prod (normalVector ι)) := by
    refine Integrable.of_bound (((hq.1.mul hh).comp he).mul (hg.comp measurable_fst)).aestronglyMeasurable
      (M*R) (ae_of_all _ fun z => ?_)
    rw [Real.norm_eq_abs,abs_mul,abs_mul,terminalLikelihood,abs_of_nonneg (hq.2 _).1]
    exact mul_le_mul ((mul_le_of_le_one_left (abs_nonneg _) (hq.2 _).2).trans (hH _))
      (hG _) (abs_nonneg _) ((abs_nonneg _).trans (hH z.1.1))
  rw [integral_prod _ hi]
  refine integral_congr_ae (ae_of_all _ fun z => ?_)
  dsimp only [terminalLikelihood]
  rw [integral_mul_const,bridgeMark_weight U C A p hq]

theorem selected_bridge_pairing [Fintype β]
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hf : Measurable F) (hF : ∀ i, ∃ M, ∀ x, |F x i| ≤ M) (i : ι)
    {G : β → (WhiteNoiseConfig (Pt 2) × Γ) → ℝ}
    (hg : ∀ d, Measurable[(regionInfo S).prod mΓ] (G d)) (hb : ∀ d, ∃ M, ∀ z, |G d z| ≤ M) (P : Measure Γ) [IsProbabilityMeasure P] :
    (∫ z, F z.1 i * G (Y z.1) (liftedState U C A p z) ∂(μ.prod ((normalVector ι).prod P))) =
      ∑ d, ∫ z, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) z.1 * recordBridgeMark μ S Y d U C A p F z.1 i * G d z ∂(μ.prod P) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  refine (selected_lifted_mark hμ hU hp hp' hC hy hf hF i hg hb P).trans
    (Finset.sum_congr rfl fun d _ => ?_)
  obtain ⟨L,hL⟩ := hF i
  obtain ⟨R,hR⟩ := hb d
  have hr : Measurable (fun x => recordMark μ (regionInfo S) Y d F x i) :=
    (measurable_pi_apply i).comp (regional_recordMark.mono (regionInfo_le S) le_rfl)
  exact integrated_bridgeMark U C A p (recordLikelihood_unit (regionInfo_le S) d) hr
    (recordMark_bound i (abs_nonneg L) (fun x => (hL x).trans (le_abs_self L)))
    (measurable_product_extension (regionInfo_le S) (hg d)) hR

end FPP3
