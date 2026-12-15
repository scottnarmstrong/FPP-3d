module

public import FPP3.Prism.HeatPartition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing only age blocks not yet exposed
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {C : ι → Pt 2} {t b r n R L u : ℝ} {m j k v : ℕ}
    {J : Finset ι} {Λ : Finset ℕ} {S : Set ι} {F : (ι → ℝ) → ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}

variable [IsFiniteMeasure P]

theorem meanHeatMoment_partition (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hd : ∀ w, DependsOn (H w) (↑(ageStrip C t (-10) b) : Set ι))
    (hr : 0 ≤ r) (hb : r ≤ b)
    (hJ : ∀ m ≤ youngLevel n, ∀ i ∈ driftStrip C t n b r m, i ∈ J → m ∈ Λ) (h : ℕ) :
    meanHeatMoment P H J h ≤ ∑ m ∈ Λ, meanHeatMoment P H (driftStrip C t n b r m) h := by
  have hi (m : ℕ) (_ : m ∈ Λ) := heatMoment_integrable (P := P) hm hL hf (driftStrip C t n b r m) h
  unfold meanHeatMoment
  rw [← integral_finsetSum _ hi]
  exact integral_mono (heatMoment_integrable hm hL hf _ _) (integrable_finsetSum _ hi)
    (fun w => heatMoment_partition hL (hf w) (hd w) hr hb hJ h)

theorem meanHeatMoment_total (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hd : ∀ w, DependsOn (H w) (↑(ageStrip C t (-10) b) : Set ι))
    (hr : 0 ≤ r) (hb : r ≤ b) (h : ℕ) :
    meanHeatMoment P H Finset.univ h ≤ ∑ m ∈ Finset.range (youngLevel n+1), meanHeatMoment P H (driftStrip C t n b r m) h :=
  meanHeatMoment_partition hm hL hf hd hr hb
    (fun _ hm _ _ _ => Finset.mem_range.mpr (Nat.lt_succ_iff.mpr hm)) h

theorem meanHeatMoment_omitted (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hd : ∀ w, DependsOn (H w) (↑(ageStrip C t (-10) b) : Set ι))
    (hr : 0 ≤ r) (hb : r ≤ b) (hb' : b ≤ 4*r)
    (l : ℕ) (hS : ∀ i ∈ ageStrip C t (ageBottom n l r) (4*r), i ∈ S) (h : ℕ) (hJ : ∀ i ∈ J, i ∉ S) :
    meanHeatMoment P H J h ≤ ∑ m ∈ Finset.Ico (l+1) (youngLevel n+1), meanHeatMoment P H (driftStrip C t n b r m) h := by
  refine meanHeatMoment_partition hm hL hf hd hr hb ?_ h
  intro m hmn i hi hj
  refine Finset.mem_Ico.mpr ⟨?_,Nat.lt_succ_iff.mpr hmn⟩
  by_contra! hml
  have hl := ageBottom_anti n hr (Nat.le_of_lt_succ hml)
  have he := (driftStrip_bounds hr hb hb' hi).2.1
  apply hJ i hj
  exact hS i (mem_ageStrip.mpr ⟨hl.trans (mem_ageStrip.mp hi).1,by linarith only [he,hb']⟩)

end FPP3
