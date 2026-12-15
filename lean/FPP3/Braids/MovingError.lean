module

public import FPP3.Braids.MovingRecord
public import FPP3.Braids.ProbabilityPerturbation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting corrected values by the Euclidean errors at moving data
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

theorem moving_error_transport (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y))
    {G : ℕ → WhiteNoiseConfig (Pt 2) → WhiteNoiseConfig (Pt 2)}
    (hG : ∀ j, MeasurePreserving (G j) μ μ)
    (hR : ∀ j ω, recordMetricError f σ L M j (G j ω) (τ j) (υ j) (ξ j) (ψ j) =
      recordMetricError f σ L M j ω t u p q) :
    TendstoInMeasure μ (fun j ω =>
      fieldCorrection (recordField f σ L M j (G j ω)) t u x y -
      fieldCorrection (recordField f σ L M j ω) t u p q) atTop (fun _ => 0) := by
  have he := moving_excess h htu ht hu hx hy
  have he' := moving_excess h htu tendsto_const_nhds tendsto_const_nhds
    (tendsto_const_nhds (x := p)) (tendsto_const_nhds (x := q))
  have hd := (he.sub_const (kinetic (u-t) x y)).sub (he'.sub_const (kinetic (u-t) p q))
  rw [sub_self,sub_self,sub_zero] at hd
  refine probability_perturbation (moving_record hμ hrad hf hσ ha hb hX h htu ht hu hx hy)
    hd hG ?_
  intro j ω
  rw [fieldCorrection,fieldCorrection,record_field_split f σ L M j ω,
    record_field_split f σ L M j (G j ω) (τ j) (υ j) (ξ j) (ψ j),hR]
  ring

end FPP3
