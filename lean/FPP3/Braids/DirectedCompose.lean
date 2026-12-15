module

public import FPP3.Braids.DirectedTriangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Composition of directed costs by an attained minimum
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {L Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {ρ : Pt 2 → ℝ}

def CostComposes (D : BraidCost) : Prop :=
  ∀ t s u : ℝ, t < s → s < u → ∀ x y : BraidSpace,
    (∀ z, D t u x y ≤ D t s x z + D s u z y) ∧
    ∃ z, D t u x y = D t s x z + D s u z y

theorem directed_compose (hρ : Measurable ρ) (ha : 0 < a) (hb : ∀ z, a ≤ ρ z ∧ ρ z ≤ b)
    (hL : 0 < L) (hQ : 0 < Q) (hW : 0 < W) : CostComposes (directedCost ρ L Q W) := by
  intro t s u hts hsu x y
  exact ⟨directed_triangle hρ (fun z => (hb z).2) hQ L W t s u x y,
    directed_exact hρ ha hb hL hW ⟨hts.le,hsu.le⟩ x y hQ⟩

theorem compose_isLeast {D : BraidCost} (h : CostComposes D)
    (hts : t < s) (hsu : s < u) (x y : BraidSpace) :
    IsLeast (range fun z => D t s x z + D s u z y) (D t u x y) := by
  obtain ⟨hh,z,hz⟩ := h t s u hts hsu x y
  exact ⟨⟨z,hz.symm⟩,by rintro _ ⟨p,rfl⟩; exact hh p⟩

theorem compose_iInf {D : BraidCost} (h : CostComposes D)
    (hts : t < s) (hsu : s < u) (x y : BraidSpace) :
    D t u x y = ⨅ z, D t s x z + D s u z y :=
  (compose_isLeast h hts hsu x y).csInf_eq.symm

end FPP3
