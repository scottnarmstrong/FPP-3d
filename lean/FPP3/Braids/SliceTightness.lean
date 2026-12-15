module

public import FPP3.Braids.SliceContainment
public import Mathlib.MeasureTheory.Measure.Tight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tightness of the spatial laws in the compact-open topology
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {T D : ℝ}
open scoped NNReal
variable {α : ℕ → ℝ≥0} {ζ : ℝ≥0∞}

theorem slice_window_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hc : 0 < c) (hd : 0 < d) :
    IsTightMeasureSet {ν | ∃ (j : ℕ) (t u : ℝ), u-t ∈ Icc c d ∧
      ν = μ.map (recordSlice hf hσ hb L M j t u)} := by
  apply isTightMeasureSet_iff_exists_isCompact_measure_compl_le.mpr
  intro ζ hζ
  obtain ⟨S,hS,hh⟩ := slice_containment hμ hrad hf hσ ha hb hX h hc hd hζ
  refine ⟨S,hS,?_⟩
  rintro _ ⟨j,t,u,htu,rfl⟩
  rw [Measure.map_apply (recordSlice_measurable hf hσ ha hb L M j t u)
    hS.isClosed.measurableSet.compl]
  exact hh j t u htu

theorem slice_tight (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) (htu : t < u) :
    IsTightMeasureSet (range fun j => μ.map (recordSlice hf hσ hb L M j t u)) := by
  have hh := slice_window_tight hμ hrad hf hσ ha hb hX h (sub_pos.mpr htu) (sub_pos.mpr htu)
  refine hh.subset ?_
  rintro _ ⟨j,rfl⟩
  exact ⟨j,t,u,⟨le_rfl,le_rfl⟩,rfl⟩

end FPP3
