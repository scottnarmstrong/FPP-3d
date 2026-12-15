module

public import FPP3.Braids.TiltAngle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving both time and space under a physical tilt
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

noncomputable def axisVelocity (ι : Fin 2) (w : ℝ) : BraidSpace :=
  w • EuclideanSpace.single ι (1:ℝ)

noncomputable def tiltTime (ι : Fin 2) (w t : ℝ) (x : BraidSpace) (r : ℝ) : ℝ :=
  tiltFactor (w*r) * (t - w * r^2 * x ι)

noncomputable def tiltSpace (ι : Fin 2) (w t : ℝ) (x : BraidSpace) (r : ℝ) : BraidSpace :=
  x + ((tiltFactor (w*r) - 1) * x ι + tiltFactor (w*r) * t * w) •
    EuclideanSpace.single ι (1:ℝ)

theorem tiltTime_continuous (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Continuous (tiltTime ι w t x) :=
  (tiltFactor_continuous.comp (continuous_const.mul continuous_id)).mul
    (continuous_const.sub ((continuous_const.mul (continuous_id.pow 2)).mul continuous_const))

theorem tiltSpace_continuous (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    Continuous (tiltSpace ι w t x) := by
  have hc : Continuous (fun r : ℝ => tiltFactor (w*r)) :=
    tiltFactor_continuous.comp (continuous_const.mul continuous_id)
  exact continuous_const.add ((((hc.sub continuous_const).mul continuous_const).add
    ((hc.mul continuous_const).mul continuous_const)).smul continuous_const)

theorem tiltTime_zero (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    tiltTime ι w t x 0 = t := by simp [tiltTime,tiltFactor_zero]

theorem tiltSpace_zero (ι : Fin 2) (w t : ℝ) (x : BraidSpace) :
    tiltSpace ι w t x 0 = x + t • axisVelocity ι w := by
  simp [tiltSpace,tiltFactor_zero,axisVelocity,smul_smul]

end FPP3
