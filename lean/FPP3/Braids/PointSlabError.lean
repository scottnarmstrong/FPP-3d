module

public import FPP3.Braids.RecordSlabPair
public import FPP3.Braids.SlabPairs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Slab error at a single pair of physical points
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
variable {X : Setting 2} {θ : ℝ} {Y : ℕ → Ω → ℝ}
open IsotropicVariance.Infra.Slab

theorem point_slab_error (hX : X.IsNormalized) (hb : X.IsUpperBound b) :
    ∃ C : ℝ, 0 < C ∧ ∀ (sl : Slab 2) (p q : Pt 2), 2 < sl.width →
      Contracts.IsSlabPair sl p p q →
      ∃ U : X.Ω → ℝ, IsOs X.P 1 (C*log (2+sl.width)^2) U ∧
        ∀ ω, |X.slabTime b sl ω p q - X.passTime ω p q| ≤ U ω := by
  obtain ⟨C,hC,hp,_⟩ := Closing.slabStatement_holds 2 (by decide) X hX b hb
  refine ⟨C,hC,?_⟩
  intro sl p q hw h
  obtain ⟨hn,hD⟩ := hp sl p hw
  refine ⟨_,hD,?_⟩
  intro ω
  rw [abs_of_nonneg (hn ω p q h)]
  exact le_iSup_slabPair hb _ _ (by linarith only [hw]) ω h

theorem scaled_slab_abs (a b c d : ℝ) (hd : 0 < d) :
    |(a-c)/d - (b-c)/d| * d = |a-b| := by
  rw [← sub_div,sub_sub_sub_cancel_right,abs_div,abs_of_pos hd,div_mul_cancel₀ _ hd.ne']

end FPP3
