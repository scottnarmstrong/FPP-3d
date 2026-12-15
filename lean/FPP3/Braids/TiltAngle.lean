module

public import FPP3.Braids.BraidPoint
public import FPP3.Prism.AxialTurn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact rotations with prescribed small slope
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

noncomputable def tiltFactor (w : ℝ) : ℝ := (√(1 + w^2))⁻¹

theorem tiltFactor_identity (w : ℝ) :
    tiltFactor w ^ 2 + (-(tiltFactor w * w)) ^ 2 = 1 := by
  have hp : 0 < 1 + w^2 := by positivity
  rw [neg_sq,mul_pow,← mul_one_add,
    tiltFactor,inv_pow,Real.sq_sqrt hp.le]
  exact inv_mul_cancel₀ hp.ne'

theorem tiltFactor_continuous : Continuous tiltFactor :=
  (continuous_const.add (continuous_id.pow 2)).sqrt.inv₀
    (fun _ => (Real.sqrt_pos_of_pos (by dsimp; positivity)).ne')

theorem tiltFactor_zero : tiltFactor 0 = 1 := by simp [tiltFactor]

noncomputable def tiltMotion (ι : Fin 2) (w r : ℝ) : Pt 2 ≃ᵃⁱ[ℝ] Pt 2 :=
  axialTurn ι 0 (tiltFactor_identity (w*r))

end FPP3
