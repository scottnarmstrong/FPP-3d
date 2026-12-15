module

public import FPP3.Prism.HeatBlockSum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From the block profile to the two variance estimates for the nonlinear part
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
variable [IsFiniteMeasure P] {M : ℝ} {α : Type*} {I : Finset α}
    {Y : α → Ω → (ι → ℝ) → ℝ} {τ ρ β : α → ℝ}
    {B : α → Set ι} {A : α → Finset ι}

theorem heatWindow_uniform (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hd : ∀ i ∈ I, ∀ w, DependsOn (Y i w) (↑(ageStrip C (τ i) (-10) (β i)) : Set ι))
    (hr : ∀ i ∈ I, 0 ≤ ρ i) (hb : ∀ i ∈ I, ρ i ≤ β i)
    (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h)))
    (h : ℕ) :
    (∑ i ∈ I, meanHeatTail P (Y i) h) ≤ 3*((π/2)^2*(1073741824 * M))*(8/11:ℝ)^h :=
  sumHeatTail_decay hm hL hf (by positivity)
    (heatMoment_total hm hL hf hd hr hb hM hu) h

theorem heatWindow_variance (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hd : ∀ i ∈ I, ∀ w, DependsOn (Y i w) (↑(ageStrip C (τ i) (-10) (β i)) : Set ι))
    (hr : ∀ i ∈ I, 0 ≤ ρ i) (hb : ∀ i ∈ I, ρ i ≤ β i)
    (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h))) :
    (∑ i ∈ I, ∫ w, variance (Y i w) (normalVector ι) ∂P) ≤
      3*((π/2)^2*(1073741824 * M)) := by
  have he : (∑ i ∈ I, meanHeatTail P (Y i) 0) =
      (∑ i ∈ I, ∫ w, variance (Y i w) (normalVector ι) ∂P) :=
    Finset.sum_congr rfl fun i hi => meanHeatTail_zero hL (hf i hi) P
  have hh := heatWindow_uniform hm hL hf hd hr hb hM hu 0
  rwa [he,pow_zero,mul_one] at hh

theorem heatWindow_spatial (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hd : ∀ i ∈ I, ∀ w, DependsOn (Y i w) (↑(ageStrip C (τ i) (-10) (β i)) : Set ι))
    (hr : ∀ i ∈ I, 0 ≤ ρ i) (hb : ∀ i ∈ I, ρ i ≤ β i)
    (hM : 0 ≤ M)
    (hu : ∀ h, 0 < h → ∀ m ≤ youngLevel n,
      (∑ i ∈ I, meanHeatMoment P (Y i) (driftStrip C (τ i) n (β i) (ρ i) m) h) ≤ M * (((m:ℝ)+h+1)^2 * √(exposureVariance m / exposureVariance h)))
    (hb' : ∀ i ∈ I, β i ≤ 4*ρ i) (l : ℕ)
    (hS : ∀ i ∈ I, ∀ k ∈ ageStrip C (τ i) (ageBottom n l (ρ i)) (4*ρ i), k ∈ B i) :
    (∑ i ∈ I, meanProjectionTail P (Y i) (B i) (exposureVariance (l+1))) ≤
      5*((π/2)^2*(1073741824 * M))*((15/16:ℝ)^l)^2 := by
  classical
  let J (i : α) := Finset.univ.filter (fun k => k ∉ B i)
  have he (i : α) (_ : i ∈ I) (k : ι) (hk : k ∈ J i) : k ∉ B i :=
    (Finset.mem_filter.mp hk).2
  have hh (i : α) (_ : i ∈ I) (k : ι) (hk : k ∉ J i) : k ∈ B i := by
    by_contra hn
    exact hk (Finset.mem_filter.mpr ⟨Finset.mem_univ _,hn⟩)
  exact sumProjectionTail_decay hm hL hf (by positivity)
    (heatMoment_total hm hL hf hd hr hb hM hu) hh
    (heatMoment_young hm hL hf hd hr hb hM hu hb' l hS he)

end FPP3
