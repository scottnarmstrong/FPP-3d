module

public import FPP3.Braids.PassageSplit
public import FPP3.Braids.BraidPoint
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An attaining crossing on each intermediate transverse plane
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {ρ : Pt 2 → ℝ}

theorem braidPoint_on_plane (hW : 0 < W) {v : Pt 2} (hv : Pt.lon v = s*L) :
    braidPoint L W s (W⁻¹ • Pt.tr v) = v := by
  refine WithLp.ofLp_injective 2 (Prod.ext hv.symm ?_)
  exact smul_inv_smul₀ hW.ne' (Pt.tr v)

theorem directed_plane_split (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hL : 0 < L) (hW : 0 < W) (hs : s ∈ Icc t u) (x y : BraidSpace) :
    ∃ z, passageTime ρ (braidPoint L W t x) (braidPoint L W u y) =
      passageTime ρ (braidPoint L W t x) (braidPoint L W s z) +
      passageTime ρ (braidPoint L W s z) (braidPoint L W u y) := by
  have hh : s*L ∈ Icc (Pt.lon (braidPoint L W t x)) (Pt.lon (braidPoint L W u y)) :=
    ⟨mul_le_mul_of_nonneg_right hs.1 hL.le,mul_le_mul_of_nonneg_right hs.2 hL.le⟩
  obtain ⟨v,hv,he⟩ := passage_level_split hρ ha hb Pt.continuous_lon hh
  refine ⟨W⁻¹ • Pt.tr v,?_⟩
  rw [braidPoint_on_plane hW hv,he]

end FPP3
