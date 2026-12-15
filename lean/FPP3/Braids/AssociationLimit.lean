module

public import FPP3.Braids.OpenClosedPair
public import FPP3.Braids.OrderedObservation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive association under weak convergence
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E ι : Type*} [TopologicalSpace E] [MeasurableSpace E]
    {P : Measure E} {G : E → ι → ℝ} {A B : Set E} {ε : ℝ}

theorem lower_open_closed [Countable ι] [StandardBorelSpace E] [OpensMeasurableSpace E]
    [IsFiniteMeasure P] (hG : Continuous G) (hA : MeasurableSet A)
    (hl : LowerObservation G A) (hε : 0 < ε) :
    ∃ U V D : Set E, IsOpen U ∧ IsClosed V ∧ LowerObservation G U ∧ U ⊆ V ∧
      A ⊆ U ∪ D ∧ V ⊆ A ∪ D ∧ P.real D ≤ ε := by
  obtain ⟨F,D,_,hd,hp,hr⟩ := cylinder_approximation (P := P) hG.measurable hA hl hε
  refine ⟨G ⁻¹' cylinderPass F,(G ⁻¹' cylinderReject F)ᶜ,D,
    (cylinderPass_open _).preimage hG,((cylinderReject_open _).preimage hG).isClosed_compl,
    cylinder_observation G F,?_,?_,?_,hd⟩
  · exact fun _ hp hr => cylinderReject_notMem hr hp
  · exact fun x hx => or_iff_not_imp_right.mpr fun hn => hp x hn hx
  · intro x hx
    by_cases h : x ∈ D
    · exact Or.inr h
    · exact Or.inl (Classical.byContradiction fun hn => hx (hr x h hn))

theorem approx_product_bound {Ω : Type*} [MeasurableSpace Ω] {Q : Measure Ω}
    [IsProbabilityMeasure Q] {U V D A B F : Set Ω}
    (hA : A ⊆ U ∪ D) (hB : B ⊆ V ∪ F)
    (hd : Q.real D ≤ ε) (hf : Q.real F ≤ ε) :
    Q.real A * Q.real B ≤ Q.real U * Q.real V + (ε + ε) := by
  have ha := (measureReal_mono hA).trans
    ((measureReal_union_le _ _).trans (add_le_add le_rfl hd))
  have hb := (measureReal_mono hB).trans
    ((measureReal_union_le _ _).trans (add_le_add le_rfl hf))
  have hε := measureReal_nonneg.trans hd
  have h₁ := mul_le_mul_of_nonneg_right ha (measureReal_nonneg (μ := Q) (s := B))
  have h₂ := mul_le_mul_of_nonneg_left hb (measureReal_nonneg (μ := Q) (s := U))
  have h₃ := mul_le_mul_of_nonneg_left (measureReal_le_one (μ := Q) (s := B)) hε
  have h₄ := mul_le_mul_of_nonneg_right (measureReal_le_one (μ := Q) (s := U)) hε
  linarith only [h₁,h₂,h₃,h₄]

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {E ι : Type*} [TopologicalSpace E] [MeasurableSpace E]
    {P : Measure E} {G : E → ι → ℝ} {A B : Set E} {ε : ℝ}
variable [PseudoMetrizableSpace E] [OpensMeasurableSpace E] [SecondCountableTopology E]
    {V : ℕ → ProbabilityMeasure E} {Q : ProbabilityMeasure E}

def LowerAssociated {E ι : Type*} [MeasurableSpace E] (P : Measure E) (G : E → ι → ℝ) : Prop :=
  ∀ A B, MeasurableSet A → MeasurableSet B → LowerObservation G A → LowerObservation G B →
    P.real A * P.real B ≤ P.real (A ∩ B)

theorem association_open_closed (hV : Tendsto V atTop (𝓝 Q))
    (h : ∀ᶠ n in atTop, LowerAssociated (V n : Measure E) G)
    {C D : Set E} (hA : IsOpen A) (hB : IsOpen B) (hC : IsClosed C) (hD : IsClosed D)
    (ha : LowerObservation G A) (hb : LowerObservation G B) (hac : A ⊆ C) (hbd : B ⊆ D) :
    (Q : Measure E).real A * (Q : Measure E).real B ≤ (Q : Measure E).real (C ∩ D) := by
  have hp : Tendsto (fun n => (V n).prod (V n)) atTop (𝓝 (Q.prod Q)) :=
    (ProbabilityMeasure.continuous_prod.tendsto (Q,Q)).comp (hV.prodMk_nhds hV)
  have he := open_closed_pair_bound hp hV (hA.prod hB) (hC.inter hD) (le_refl 0) (by
    filter_upwards [h] with n hn
    rw [add_zero,ProbabilityMeasure.toMeasure_prod,measureReal_prod_prod]
    exact (hn A B hA.measurableSet hB.measurableSet ha hb).trans
      (measureReal_mono (inter_subset_inter hac hbd)))
  rwa [add_zero,ProbabilityMeasure.toMeasure_prod,measureReal_prod_prod] at he

theorem association_limit [Countable ι] [StandardBorelSpace E] (hG : Continuous G)
    (hV : Tendsto V atTop (𝓝 Q)) (h : ∀ᶠ n in atTop, LowerAssociated (V n : Measure E) G) :
    LowerAssociated (Q : Measure E) G := by
  intro A B hA hB ha hb
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hδ : 0 < ε/4 := by positivity
  obtain ⟨U,U',D,hu,hu',h₁,h₂,h₃,h₄,hd⟩ :=
    lower_open_closed (P := (Q : Measure E)) hG hA ha hδ
  obtain ⟨W,W',F,hw,hw',h₅,h₆,h₇,h₈,hf⟩ :=
    lower_open_closed (P := (Q : Measure E)) hG hB hb hδ
  have hp := approx_product_bound h₃ h₇ hd hf
  have he := association_open_closed hV h hu hw hu' hw' h₁ h₅ h₂ h₆
  have hi : U' ∩ W' ⊆ A ∩ B ∪ (D ∪ F) := by
    rintro x ⟨hx,hy⟩
    exact (h₄ hx).elim (fun ha => (h₈ hy).elim (fun hb => Or.inl ⟨ha,hb⟩)
      (fun hf => Or.inr (Or.inr hf))) (fun hd => Or.inr (Or.inl hd))
  have hr := (measureReal_mono (μ := (Q : Measure E)) hi).trans
    ((measureReal_union_le _ _).trans (add_le_add le_rfl (measureReal_union_le _ _)))
  linarith only [hp,he,hr,hd,hf]

end FPP3
