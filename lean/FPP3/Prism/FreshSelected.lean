module

public import FPP3.Prism.ChangeExpectations
public import FPP3.Prism.Saving
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Square integrability of the reference test at the selected record
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {v D r : ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))} {ψ : ℝ → ℝ}

theorem memLp_bounded_test {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsFiniteMeasure P] {F : Ω → ℝ} {M : ℝ}
    (hm : Measurable F) (hb : ∀ ω, |F ω| ≤ M) (hψ : Continuous ψ) :
    MemLp (fun ω => ψ (F ω)) 2 P := by
  obtain ⟨K,hK⟩ := (isCompact_Icc (a := -M) (b := M)).exists_bound_of_continuousOn
    hψ.continuousOn
  exact MemLp.of_bound (hψ.measurable.comp hm).aestronglyMeasurable K
    (ae_of_all _ fun ω => hK (F ω) (abs_le.mp (hb ω)))

theorem memLp_reference_test (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p A B E : ℝ) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (hψ : Continuous ψ) :
    MemLp (fun x => ψ (referenceChange U C p A B E v f σ Q δ W c u t d ν x)) 2 (normalVector ι) :=
  memLp_bounded_test (measurable_fresh_slice (measurable_referenceChange hf hσ ha hb U C
    p A B E v Q δ W c u t d) ν)
    (referenceChange_abs_le hf hσ ha hb U C p A B E hv hQ hδ hδ' W c u t d ν) hψ

theorem measurable_fresh_change_fixed (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E v Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (fun z : Drawing ι => freshChange U C p A B E v f σ Q δ W c u t d z.1 z.2) := by
  let G := fun z : Drawing ι => (cutCenter U C p A z.1,z.2)
  have hg : Measurable G :=
    ((measurable_cutCenter hU C hp hp' A).comp measurable_fst).prodMk measurable_snd
  have hh := (measurable_referenceChange hf hσ ha hb U C p A B E v Q δ W c u t d).comp hg
  simp only [Function.comp_def, Function.uncurry_apply_pair, G] at hh
  unfold freshChange
  exact hh

theorem measurable_fresh_change (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E v Q δ W c u t : ℝ)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i}) :
    Measurable (fun z : Drawing ι => freshChange U C p A B E v f σ Q δ W c u t (R z.1.1) z.1 z.2) :=
  measurable_selected (D := fun z : Drawing ι => R z.1.1)
    (fun d => (hd d).preimage (measurable_fst.comp measurable_fst))
    (measurable_fresh_change_fixed hf hσ ha hb hU C hp hp' A B E v Q δ W c u t)

theorem memLp_fresh_change [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hU : OrthoTests U) (C : ι → Pt 2) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (A B E : ℝ) (hv : 0 < v) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ)
    {R : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {w | R w = i})
    (hψ : Continuous ψ) :
    MemLp (fun z : Drawing ι => ψ (freshChange U C p A B E v f σ Q δ W c u t (R z.1.1) z.1 z.2))
      2 (drawLaw μ ι) :=
  memLp_bounded_test (measurable_fresh_change hf hσ ha hb hU C hp hp' A B E v Q δ W c u t hd)
    (fun z => referenceChange_abs_le hf hσ ha hb U C p A B E hv hQ hδ hδ' W c u t
      (R z.1.1) (cutCenter U C p A z.1) z.2) hψ

end FPP3
