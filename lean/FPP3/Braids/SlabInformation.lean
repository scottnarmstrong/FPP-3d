module

public import FPP3.Braids.ScaledSlab
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent information on intervals with disjoint interiors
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

theorem scaledSlab_disjoint (hD : 0 < D)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    Pairwise (Function.onFun Disjoint fun i => interior (scaledSlab D (α i) (β i)).set) := by
  intro i k hik
  refine Set.disjoint_left.mpr ?_
  intro z hi hk
  exact Set.disjoint_left.mp (hd hik) (scaledSlab_interior hD hi) (scaledSlab_interior hD hk)

theorem scaledSlab_independent [Countable I] (X : Setting 2) (hD : 0 < D)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i))) :
    iIndep (fun i => X.info (scaledSlab D (α i) (β i)).set) X.P :=
  X.iIndep_info I _ (fun _ => measurableSet_slab_set _)
    (fun _ => volume_frontier_slab_set _) (scaledSlab_disjoint hD hd)

theorem independent_slab_observations [Countable I] (X : Setting 2) (hD : 0 < D)
    (hd : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i)))
    {Z : Type*} [MeasurableSpace Z] {Y : I → X.Ω → Z}
    (hY : ∀ i, Measurable[X.info (scaledSlab D (α i) (β i)).set] (Y i)) :
    iIndepFun Y X.P := by
  rw [iIndepFun_iff_iIndep]
  exact iIndep_of_iIndep_of_le (scaledSlab_independent X hD hd)
    (fun i => (hY i).comap_le)

end FPP3
