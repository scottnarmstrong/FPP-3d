module

public import FPP3.Prism.SlopeProxy
public import FPP3.Prism.PhysicalHardy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price slopes compared with conditional marks at a selected record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {β : Type*} [Fintype β] {F : WhiteNoiseConfig (Pt 2) → ι → ℝ} {L η : ℝ} {V : Finset ι}
    {H : β → (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) → (ι → ℝ) → ℝ}
    {Y : WhiteNoiseConfig (Pt 2) → β}

noncomputable def recordDriftProxy (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ)
    (V : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) : ℝ :=
  ∑ d, ∑ i ∈ V, √s*|driftPair μ U C A s (recordLikelihood μ (regionInfo S) Y d) (fun x => recordMark μ (regionInfo S) Y d F x i) i|

theorem recordDriftProxy_nonneg (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A s : ℝ)
    (V : Finset ι) (F : WhiteNoiseConfig (Pt 2) → ι → ℝ) :
    0 ≤ recordDriftProxy μ S Y U C A s V F :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ =>
    mul_nonneg (sqrt_nonneg _) (abs_nonneg _)

theorem uniform_coordinate_bound {χ Ω : Type*} [Fintype χ] {G : χ → Ω → ℝ}
    (h : ∀ i, ∃ L, ∀ w, |G i w| ≤ L) :
    ∃ L, 0 ≤ L ∧ ∀ i w, |G i w| ≤ L := by
  choose L hL using h
  refine ⟨∑ i, |L i|, Finset.sum_nonneg fun i _ => abs_nonneg _, fun i w => ?_⟩
  exact ((hL i w).trans (le_abs_self _)).trans
    (Finset.single_le_sum (f := fun i => |L i|) (fun _ _ => abs_nonneg _) (Finset.mem_univ _))

theorem record_slope_proxy [IsProbabilityMeasure μ]
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hs : 0 < s) (hs' : s ≤ 1) (S : Set (Pt 2)) (Y : WhiteNoiseConfig (Pt 2) → β)
    (hF : ∀ i, ∃ L, ∀ w, |F w i| ≤ L)
    (hH : ∀ d, Measurable (Function.uncurry (H d))) (hM : ∀ d z x, |H d z x| ≤ M)
    (hτ : τ ∈ Icc (0:ℝ) 1) (hη : 0 < η) (V : Finset ι) :
    -τ*√s*(∑ d, ∑ i ∈ V, ∫ z, bridgeLikelihood U C A s (recordLikelihood μ (regionInfo S) Y d) z.1 * bridgeDrift U C A s (recordLikelihood μ (regionInfo S) Y d) z.1 i * normalFirst (H d z) i ∂μ.prod (normalVector ι)) ≤
      recordDriftProxy μ S Y U C A s V F + (1/η)*(s*recordDriftEnergy μ S Y U C A s V) +
      (η*τ^2)*recordSlopeError μ (normalVector ι) S Y U C A s V F H := by
  obtain ⟨L,hL,hb⟩ := uniform_coordinate_bound (G := fun i w => F w i) hF
  have hf (d : β) : Measurable (recordMark μ (regionInfo S) Y d F) :=
    regional_recordMark.mono (regionInfo_le S) le_rfl
  have hh := Finset.sum_le_sum (s := Finset.univ) fun d _ =>
    signed_slope_proxy (μ := μ) hU C A hs hs'
      (recordLikelihood_unit (P := μ) (D := Y) (regionInfo_le S) d)
      (F := fun i x => recordMark μ (regionInfo S) Y d F x i)
      (fun i => (measurable_pi_apply i).comp (hf d)) hL
      (fun i => recordMark_bound i hL (hb i)) (hH d) (hM d) hτ hη V
  rw [← Finset.mul_sum,Finset.sum_add_distrib,Finset.sum_add_distrib,
    ← Finset.mul_sum (a := 1/η),← Finset.mul_sum (a := s),← Finset.mul_sum (a := η*τ^2)] at hh
  exact hh

end FPP3
