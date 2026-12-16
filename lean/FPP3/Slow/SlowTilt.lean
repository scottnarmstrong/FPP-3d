module

public import FPP3.Slow.SlowEndpoint
public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.MovingRecord
public import FPP3.Braids.RecordTilt
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rotation of the physical coordinates at vanishing angle
-/

@[expose] public section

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
open IsotropicVariance.Paper.Proofs.Bridge

noncomputable def slowAspect (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) : ℝ :=
  slowWidth M j (L j) / L j

noncomputable def slowTilt (L : ℕ → ℝ) (M : SlowParameters) (ι : Fin 2) (w : ℝ) (j : ℕ) :
    Pt 2 ≃ᵃⁱ[ℝ] Pt 2 := tiltMotion ι w (slowAspect L M j)

theorem slow_rotated_time (h : SlowEnvelope P F M L) (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Tendsto (fun j => tiltTime ι w t x (slowAspect L M j)) atTop (𝓝 t) := by
  simpa only [Function.comp_def,slowAspect,tiltTime_zero] using
    ((tiltTime_continuous ι w t x).tendsto 0).comp (slow_width_ratio h)

theorem slow_rotated_space (h : SlowEnvelope P F M L) (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Tendsto (fun j => tiltSpace ι w t x (slowAspect L M j)) atTop
      (𝓝 (x + t • axisVelocity ι w)) := by
  simpa only [Function.comp_def,slowAspect,tiltSpace_zero] using
    ((tiltSpace_continuous ι w t x).tendsto 0).comp (slow_width_ratio h)

theorem slowPoint_tilt (h : SlowEnvelope P F M L) (ι : Fin 2) (w t : ℝ)
    (x : BraidSpace) (j : ℕ) :
    slowTilt L M ι w j (slowPoint L M j t x) =
      slowPoint L M j (tiltTime ι w t x (slowAspect L M j))
        (tiltSpace ι w t x (slowAspect L M j)) :=
  braidPoint_tilt ι w t x (slow_length_pos h j) _

theorem slowMetricError_tilt (h : SlowEnvelope P F M L)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (ι : Fin 2) (w t u : ℝ) (x y : BraidSpace) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) :
    slowMetricError f σ L M j (whiteAct (slowTilt L M ι w j) ω)
      (tiltTime ι w t x (slowAspect L M j)) (tiltTime ι w u y (slowAspect L M j))
      (tiltSpace ι w t x (slowAspect L M j)) (tiltSpace ι w u y (slowAspect L M j)) =
      slowMetricError f σ L M j ω t u x y := by
  unfold slowMetricError
  rw [← slowPoint_tilt h,← slowPoint_tilt h,white_motion_error hrad]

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
variable {τ υ : ℕ → ℝ} {ξ ψ : ℕ → BraidSpace}

theorem slow_moving_excess (h : SlowEnvelope P F M L) (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y)) :
    Tendsto (fun j => slowExcess L M j (τ j) (υ j) (ξ j) (ψ j))
      atTop (𝓝 (kinetic (u-t) x y)) := by
  obtain ⟨c,d,B,hc,_,_,_,_,_,hw⟩ := moving_window htu ht hu hx hy
  have hk : Tendsto (fun j => kinetic (υ j-τ j) (ξ j) (ψ j))
      atTop (𝓝 (kinetic (u-t) x y)) :=
    ((hx.dist hy).pow 2).div ((hu.sub ht).const_mul 2)
      (mul_ne_zero (by norm_num) (sub_pos.mpr htu).ne')
  rw [Metric.tendsto_nhds]
  intro ε hε
  filter_upwards [hw,slow_euclidean h hc B (half_pos hε),
    Metric.tendsto_nhds.mp hk _ (half_pos hε)] with j hj he hd
  refine lt_of_le_of_lt (dist_triangle _ (kinetic (υ j-τ j) (ξ j) (ψ j)) _) ?_
  rw [Real.dist_eq]
  exact (add_lt_add_of_le_of_lt (he _ _ _ _ hj.1.1 hj.2.1 hj.2.2) hd).trans_eq (add_halves ε)

theorem moving_slow (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (htu : t < u)
    (ht : Tendsto τ atTop (𝓝 t)) (hu : Tendsto υ atTop (𝓝 u))
    (hx : Tendsto ξ atTop (𝓝 x)) (hy : Tendsto ψ atTop (𝓝 y)) :
    TendstoInMeasure μ (fun j ω => slowField f σ L M j ω (τ j) (υ j) (ξ j) (ψ j) -
      slowField f σ L M j ω t u x y) atTop (fun _ => 0) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨c,d,B,hc,hd,hB,hcd,hxB,hyB,hw⟩ := moving_window htu ht hu hx hy
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  rw [Metric.tendsto_nhds]
  intro δ hδ
  obtain ⟨η,hη,hh⟩ := slowRecord_uniform_modulus hμ hrad hf hσ ha hb hX h hc hd hB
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

end

end FPP3
