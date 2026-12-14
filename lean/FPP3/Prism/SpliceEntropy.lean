module

public import FPP3.Prism.SpliceTest
public import FPP3.Prism.EntropyTest
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial entropy inequalities from product tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {ε : ℝ}

noncomputable def spliceInformation (S : Set ι) (q : (ι → ℝ) → ℝ) : ℝ :=
  atomInformation (normalVector ι) (spliceAverage S q)

theorem spliceInformation_nonneg (S : Set ι) (hq : UnitLikelihood q) :
    0 ≤ spliceInformation S q :=
  atomInformation_nonneg (spliceAverage_unit S hq)

theorem spliceInformation_test (hq : UnitLikelihood q)
    (hf : Measurable F) (hi : Integrable F (normalVector ι))
    (he : Integrable (fun x => exp (F x)) (normalVector ι))
    (hb : (∫ x, exp (F x) ∂normalVector ι) ≤ 1)
    (h : DependsOn F S) :
    (∫ x, q x * F x ∂normalVector ι) ≤ spliceInformation S q := by
  rw [spliceAverage_test hq hf hi h]
  have hs := spliceAverage_unit S hq
  exact atom_exponential_test (likelihood_integrable hs) (ae_of_all _ hs.2) hi he hb

theorem spliceInformation_approx (S : Set ι) (hq : UnitLikelihood q) (hε : 0 < ε) :
    ∃ F : (ι → ℝ) → ℝ, Measurable F ∧ DependsOn F S ∧ Integrable F (normalVector ι) ∧
      Integrable (fun x => exp (F x)) (normalVector ι) ∧ (∫ x, exp (F x) ∂normalVector ι) ≤ 1 ∧
      spliceInformation S q ≤ (∫ x, q x * F x ∂normalVector ι) + ε := by
  have hs := spliceAverage_unit S hq
  obtain ⟨g,hg,hi,he,hb,hl⟩ :=
    entropy_test_exists (P := normalVector ι) hs hε
  have hd : DependsOn (g ∘ spliceAverage S q) S :=
    fun _ _ h => congrArg g (dependsOn_spliceAverage S q h)
  refine ⟨_,hg.comp hs.1,hd,hi,he,hb,?_⟩
  rw [spliceAverage_test hq (hg.comp hs.1) hi hd]
  exact hl

theorem spliceInformation_le (S : Set ι) (hq : UnitLikelihood q) :
    spliceInformation S q ≤ atomInformation (normalVector ι) q := by
  by_contra! h
  let ε := (spliceInformation S q - atomInformation (normalVector ι) q)/2
  obtain ⟨F,_,_,hi,he,hb,hl⟩ :=
    spliceInformation_approx S hq (show 0 < ε by unfold ε; linarith only [h])
  have hh : (∫ x, q x * F x ∂normalVector ι) ≤ atomInformation (normalVector ι) q :=
    atom_exponential_test (likelihood_integrable hq) (ae_of_all _ hq.2) hi he hb
  unfold ε at hl
  linarith only [h,hl,hh]

theorem spliceInformation_mono (hq : UnitLikelihood q) (h : S ⊆ T) :
    spliceInformation S q ≤ spliceInformation T q := by
  by_contra! hh
  let ε := (spliceInformation S q - spliceInformation T q)/2
  obtain ⟨F,hf,hd,hi,he,hb,hl⟩ :=
    spliceInformation_approx S hq (show 0 < ε by unfold ε; linarith only [hh])
  have hu := spliceInformation_test hq hf hi he hb (hd.mono h)
  unfold ε at hl
  linarith only [hh,hl,hu]

theorem spliceInformation_disjoint (hq : UnitLikelihood q) (hd : Disjoint S T) :
    spliceInformation S q + spliceInformation T q ≤ spliceInformation (S ∪ T) q := by
  by_contra! hh
  let ε := (spliceInformation S q + spliceInformation T q - spliceInformation (S ∪ T) q)/4
  have hε : 0 < ε := by unfold ε; linarith only [hh]
  obtain ⟨F,hf,hs,hi,he,hb,hl⟩ := spliceInformation_approx S hq hε
  obtain ⟨G,hg,ht,hj,he',hb',hl'⟩ := spliceInformation_approx T hq hε
  have hd' : DependsOn (fun x => F x + G x) (S ∪ T) := fun _ _ h =>
    congrArg₂ (· + ·) (hs.mono subset_union_left h) (ht.mono subset_union_right h)
  have heF : DependsOn (fun x => exp (F x)) S := fun _ _ h => congrArg exp (hs h)
  have heG : DependsOn (fun x => exp (G x)) T := fun _ _ h => congrArg exp (ht h)
  obtain ⟨hp,hp'⟩ := splice_disjoint_mul hf.exp hg.exp he he' heF heG hd
  have hm : (∫ x, exp (F x) * exp (G x) ∂normalVector ι) ≤ 1 := by
    rw [hp']
    exact (mul_le_of_le_one_right (integral_nonneg (fun _ => (exp_pos _).le)) hb').trans hb
  have hu := spliceInformation_test hq (F := fun x => F x+G x) (hf.add hg) (hi.add hj)
    (by simpa only [exp_add] using hp) (by simpa only [exp_add] using hm) hd'
  simp_rw [mul_add] at hu
  rw [integral_add (likelihood_mul_integrable hq hi) (likelihood_mul_integrable hq hj)] at hu
  unfold ε at hl hl'
  linarith only [hh,hl,hl',hu]

end FPP3
