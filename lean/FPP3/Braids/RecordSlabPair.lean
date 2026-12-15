module

public import FPP3.Braids.ScaledFaces
public import FPP3.Braids.RecordScales
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fixed evaluations eventually form admissible slab pairs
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
variable {D : ℝ} {I : Type} {α β : I → ℝ}
open IsotropicVariance.Infra.Slab

theorem record_slab_pair (h : CriticalRecords P F M L)
    (htu : t < u) (x y : BraidSpace) :
    ∀ᶠ j in atTop, 2 < (scaledSlab (L j) t u).width ∧
      Contracts.IsSlabPair (scaledSlab (L j) t u) (recordPoint L M j t x)
        (recordPoint L M j t x) (recordPoint L M j u y) := by
  have hp := sub_pos.mpr htu
  have he := (critical_width_ratio h).mul_const (dist x y)
  rw [zero_mul] at he
  filter_upwards [he.eventually (ge_mem_nhds hp),
    (Tendsto.const_mul_atTop hp (tendsto_critical_length h)).eventually
      (eventually_gt_atTop 2)] with j hj hh
  have hl := critical_length_pos h j
  refine ⟨hh,scaledSlab_admissible hl.le (recordWidth_pos h.1 _ hl).le htu.le ?_⟩
  rw [← div_le_iff₀ hl,mul_div_right_comm]
  exact hj

end FPP3
