module

public import FPP3.Braids.MovingExcess
public import FPP3.Braids.UniformModulus
public import Mathlib.MeasureTheory.Function.ConvergenceInMeasure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Continuity of record evaluations in probability along moving data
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
variable {C : ℝ}
variable {R k : ℕ}
variable {ι : Fin 2} {w : ℝ}
variable {τ υ : ℕ → ℝ} {ξ ψ : ℕ → BraidSpace}

theorem moving_record (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y)) :
    TendstoInMeasure μ (fun j ω => recordField f σ L M j ω (τ j) (υ j) (ξ j) (ψ j) -
      recordField f σ L M j ω t u x y) atTop (fun _ => 0) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨c,d,B,hc,hd,hB,hcd,hxB,hyB,hw⟩ := moving_window htu ht hu hx hy
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨η,hη,hh⟩ := record_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB
    (half_pos hε) (half_pos hδ)
  filter_upwards [hw,Metric.tendsto_nhds.mp ht _ hη,Metric.tendsto_nhds.mp hu _ hη,
    Metric.tendsto_nhds.mp hx _ hη,Metric.tendsto_nhds.mp hy _ hη] with j hj ht' hu' hx' hy'
  rw [Real.dist_eq,sub_zero,abs_of_nonneg measureReal_nonneg]
  rw [Real.dist_eq] at ht' hu'
  refine lt_of_le_of_lt (le_trans (measureReal_mono ?_) (hh j _ _ _ _ hj.1 hcd ht'.le hu'.le))
    (half_lt_self hδ)
  intro ω hω h₀
  simp only [Set.mem_ofPred_eq,sub_zero,Real.norm_eq_abs] at hω
  exact (not_lt.mpr hω) ((h₀ _ _ _ _ hj.2.1 hj.2.2 hxB hyB hx'.le hy'.le).trans_lt
    (half_lt_self hε))

end FPP3
