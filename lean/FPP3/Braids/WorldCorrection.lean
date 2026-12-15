module

public import FPP3.Braids.LocalAgreement
public import FPP3.Braids.LocalEnvelope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Moving the kinetic correction to and from record coordinates
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}


theorem localField_world_error (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (hab : a < b) (x y : BraidSpace) :
    rationalError (localField ν hr t z X) a b x y =
      rationalError X (worldTime r t a) (worldTime r t b)
        (worldPoint (localWidth ν r) z x) (worldPoint (localWidth ν r) z y) /
          localGauge ν r := by
  rw [localField_error hν hr hr' _ _ _ hab,translated_error]
  rfl

theorem world_kinetic (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (hab : a < b) (x y : BraidSpace) :
    kinetic ((worldTime r t b:ℝ)-worldTime r t a) (worldPoint (localWidth ν r) z x)
      (worldPoint (localWidth ν r) z y) = kinetic ((b:ℝ)-a) x y * localGauge ν r := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hQ := localGauge_pos hν hp hr'
  have he := localField_world_error hν hr hr' t z (0:RationalField) hab x y
  rw [rationalError,rationalError,localField_cost,sub_div] at he
  exact (div_eq_iff hQ.ne').mp (by linarith only [he])

theorem localTrack_kinetic (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (hab : a < b) (w : RationalTrajectory) :
    kineticLink (localTrack (localWidth ν r) r t z w) a b * localGauge ν r =
      kineticLink w (worldTime r t a) (worldTime r t b) := by
  have hW := localWidth_pos hν (by exact_mod_cast hr) hr'
  rw [kineticLink,kineticLink,← world_kinetic hν hr hr' t z hab,
    localTrack,localTrack,worldPoint_local hW,worldPoint_local hW]

theorem CylinderError.localize (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (h : CylinderError X (worldTime r t a) (worldTime r t b)
      z (R*localWidth ν r) (M*localGauge ν r)) :
    CylinderError (localField ν hr t z X) a b 0 R M := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  intro d e hd hde he x y hx hy
  rw [dist_zero_right] at hx hy
  rw [localField_world_error hν hr hr' _ _ _ hde,abs_div,abs_of_pos hQ,div_le_iff₀ hQ]
  have hu := worldTime_strict hr t
  exact h _ _ (hu.monotone hd) (hu hde) (hu.monotone he) _ _
    (by rw [worldPoint_distance hW]; exact mul_le_mul_of_nonneg_right hx hW.le)
    (by rw [worldPoint_distance hW]; exact mul_le_mul_of_nonneg_right hy hW.le)

end FPP3
