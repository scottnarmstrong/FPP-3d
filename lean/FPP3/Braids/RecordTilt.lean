module

public import FPP3.Braids.TiltEmbedding
public import FPP3.Braids.CriticalEuclidean
public import FPP3.Braids.WhiteMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rotated record errors and the limiting shear of the endpoints
-/

@[expose] public section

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
open IsotropicVariance.Paper.Proofs.Bridge

noncomputable def recordAspect (L : ℕ → ℝ) (M : ℝ) (j : ℕ) : ℝ :=
  recordWidth M j (L j) / L j

noncomputable def recordTilt (L : ℕ → ℝ) (M : ℝ) (ι : Fin 2) (w : ℝ) (j : ℕ) :
    Pt 2 ≃ᵃⁱ[ℝ] Pt 2 := tiltMotion ι w (recordAspect L M j)

theorem rotated_time (h : CriticalRecords P F M L) (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Tendsto (fun j => tiltTime ι w t x (recordAspect L M j)) atTop (𝓝 t) := by
  simpa only [Function.comp_def,recordAspect,tiltTime_zero] using
    ((tiltTime_continuous ι w t x).tendsto 0).comp (critical_width_ratio h)

theorem rotated_space (h : CriticalRecords P F M L) (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Tendsto (fun j => tiltSpace ι w t x (recordAspect L M j)) atTop
      (𝓝 (x + t • axisVelocity ι w)) := by
  simpa only [Function.comp_def,recordAspect,tiltSpace_zero] using
    ((tiltSpace_continuous ι w t x).tendsto 0).comp (critical_width_ratio h)

theorem recordPoint_tilt (h : CriticalRecords P F M L) (ι : Fin 2) (w t : ℝ)
    (x : BraidSpace) (j : ℕ) :
    recordTilt L M ι w j (recordPoint L M j t x) =
      recordPoint L M j (tiltTime ι w t x (recordAspect L M j))
        (tiltSpace ι w t x (recordAspect L M j)) :=
  braidPoint_tilt ι w t x (critical_length_pos h j) _

theorem recordMetricError_tilt (h : CriticalRecords P F M L)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (σ : ℝ → ℝ)
    (ι : Fin 2) (w t u : ℝ) (x y : BraidSpace) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) :
    recordMetricError f σ L M j (whiteAct (recordTilt L M ι w j) ω)
      (tiltTime ι w t x (recordAspect L M j)) (tiltTime ι w u y (recordAspect L M j))
      (tiltSpace ι w t x (recordAspect L M j)) (tiltSpace ι w u y (recordAspect L M j)) =
      recordMetricError f σ L M j ω t u x y := by
  unfold recordMetricError
  rw [← recordPoint_tilt h,← recordPoint_tilt h,white_motion_error hrad]

end FPP3
