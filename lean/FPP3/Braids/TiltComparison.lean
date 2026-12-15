module

public import FPP3.Braids.MovingError
public import FPP3.Braids.RecordTilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Convergence in probability under a shear of the scaled endpoints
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
open IsotropicVariance.Paper.Proofs.Bridge

theorem record_tilt_comparison (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (ι : Fin 2) (w : ℝ) (htu : t < u) (x y : BraidSpace) :
    TendstoInMeasure μ (fun j ω =>
      fieldCorrection (recordField f σ L M j (whiteAct (recordTilt L M ι w j) ω)) t u
        (x + t • axisVelocity ι w) (y + u • axisVelocity ι w) -
      fieldCorrection (recordField f σ L M j ω) t u x y) atTop (fun _ => 0) :=
  moving_error_transport hμ hrad hf hσ ha hb hX h htu (rotated_time h ι w t x)
    (rotated_time h ι w u y) (rotated_space h ι w t x) (rotated_space h ι w u y)
    (fun j => white_motion_preserving hμ (recordTilt L M ι w j))
    (recordMetricError_tilt h hrad σ ι w t u x y)

end FPP3
