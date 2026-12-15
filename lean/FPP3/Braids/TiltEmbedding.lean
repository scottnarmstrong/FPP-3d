module

public import FPP3.Braids.TiltCoordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact conjugation of small rotations through the scaled embedding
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

theorem braidPoint_tilt (ι : Fin 2) (w t : ℝ) (x : BraidSpace) {D : ℝ} (hD : 0 < D)
    (W : ℝ) :
    tiltMotion ι w (W/D) (braidPoint D W t x) =
      braidPoint D W (tiltTime ι w t x (W/D)) (tiltSpace ι w t x (W/D)) := by
  refine WithLp.ofLp_injective 2 (Prod.ext ?_ ?_)
  · change Pt.lon _ = Pt.lon _
    rw [tiltMotion,axialTurn_lon,braidPoint_lon,braidPoint_tr,braidPoint_lon]
    simp only [PiLp.smul_apply,smul_eq_mul,tiltTime]
    field_simp
    ring
  change Pt.tr _ = Pt.tr _
  rw [tiltMotion,axialTurn_tr,braidPoint_lon,braidPoint_tr,braidPoint_tr]
  apply PiLp.ext
  intro k
  by_cases hk : k = ι
  · simp [tiltSpace,hk]
    field_simp
  simp [tiltSpace,hk]

end FPP3
