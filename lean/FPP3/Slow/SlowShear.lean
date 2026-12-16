module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowTilt
public import FPP3.Braids.ShearInvariance
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Shear invariance of the limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_moving_error_transport (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y))
    {G : ℕ → WhiteNoiseConfig (Pt 2) → WhiteNoiseConfig (Pt 2)}
    (hG : ∀ j, MeasurePreserving (G j) μ μ)
    (hR : ∀ j ω, slowMetricError f σ L M j (G j ω) (τ j) (υ j) (ξ j) (ψ j) =
      slowMetricError f σ L M j ω t u p q) :
    TendstoInMeasure μ (fun j ω =>
      fieldCorrection (slowField f σ L M j (G j ω)) t u x y -
      fieldCorrection (slowField f σ L M j ω) t u p q) atTop (fun _ => 0) := by
  have he := slow_moving_excess h htu ht hu hx hy
  have he' := slow_moving_excess h htu tendsto_const_nhds tendsto_const_nhds
    (tendsto_const_nhds (x := p)) (tendsto_const_nhds (x := q))
  have hd := (he.sub_const (kinetic (u-t) x y)).sub (he'.sub_const (kinetic (u-t) p q))
  rw [sub_self,sub_self,sub_zero] at hd
  refine probability_perturbation (moving_slow hμ hrad hf hσ ha hb hX h htu ht hu hx hy)
    hd hG ?_
  intro j ω
  rw [fieldCorrection,fieldCorrection,slowRecord_field_split f σ L M j ω,
    slowRecord_field_split f σ L M j (G j ω) (τ j) (υ j) (ξ j) (ψ j),hR]
  ring

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {C : ℝ}
variable {R k : ℕ}
variable {ι : Fin 2} {w : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge

theorem slowRecord_tilt_comparison (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (ι : Fin 2) (w : ℝ) (htu : t < u) (x y : BraidSpace) :
    TendstoInMeasure μ (fun j ω =>
      fieldCorrection (slowField f σ L M j (whiteAct (slowTilt L M ι w j) ω)) t u
        (x + t • axisVelocity ι w) (y + u • axisVelocity ι w) -
      fieldCorrection (slowField f σ L M j ω) t u x y) atTop (fun _ => 0) :=
  slow_moving_error_transport hμ hrad hf hσ ha hb hX h htu (slow_rotated_time h ι w t x)
    (slow_rotated_time h ι w u y) (slow_rotated_space h ι w t x) (slow_rotated_space h ι w u y)
    (fun j => white_motion_preserving hμ (slowTilt L M ι w j))
    (slowMetricError_tilt h hrad σ ι w t u x y)

end

section

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {ι : Fin 2} {w : ℝ}

theorem slow_rational_axis_invariance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (ι : Fin 2) (w : ℝ) :
    MeasurePreserving (shearRational (axisVelocity ι w))
      (ν : Measure RationalField) (ν : Measure RationalField) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  refine limiting_symmetry (fun j => slowRational_measurable hf hσ ha hb L M (φ j))
    (slow_rational_distribution hμ hf hσ ha hb hν)
    (fun j => white_motion_preserving hμ (slowTilt L M ι w (φ j)))
    (shearRational_continuous _) rationalObservation_continuous rationalObservation_generates ?_
  rintro ⟨i,x,y⟩
  simp only [rationalObservation,shearRational_difference]
  exact (slowRecord_tilt_comparison hμ hrad hf hσ ha hb hX h ι w (step_order i) x y).comp
    hφ.tendsto_atTop

theorem slow_rational_shear_invariant (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalShearInvariant ν := by
  intro v
  have he := slow_rational_axis_invariance hμ hrad hf hσ ha hb hX h hφ hν
  rw [axisVelocity_decompose v,shearRational_add]
  exact (he 0 (v 0)).comp (he 1 (v 1))

end

end FPP3
