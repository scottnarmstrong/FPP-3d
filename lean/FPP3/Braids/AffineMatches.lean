module

public import FPP3.Braids.RecordMatched
public import FPP3.Braids.AffineNet
public import FPP3.Braids.TrackGraph
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independent and single-field affine matches on a bounded window
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


def affineMatch (a b : ℚ) (B D δ : ℝ) : Set (RationalField × RationalField) :=
  {V | ∃ w w', TracksIn a b B w ∧ TracksIn a b B w' ∧ AffineClose a b δ w w' ∧
    ActionLe V.1 w (Icc a b) a b D ∧ ActionLe V.2 w' (Icc a b) a b D}

def affineClash (a b : ℚ) (B D δ : ℝ) : Set RationalField :=
  {X | ∃ w w', TracksIn a b B w ∧ TracksIn a b B w' ∧ AffineClose a b δ w w' ∧
    Disjoint (trackGraph a b w) (trackGraph a b w') ∧
    ActionLe X w (Icc a b) a b D ∧ ActionLe X w' (Icc a b) a b D}

theorem affineMatch_net (hab : a < b) (D : ℝ) (hm : 2*B+1 ≤ (m:ℝ)) (hk : 1 ≤ k)
    (hδ : 0 < δ) (hd : δ ≤ 1/2) (he : meshRadius k ≤ δ) :
    affineMatch a b B D δ ⊆ ⋃ i : AffineNet m k, matchedHit a b B (5*δ) D (netTrack a b i) := by
  rintro V ⟨w,w',hw,hw',ha,h₁,h₂⟩
  obtain ⟨i,hi⟩ := ha.cover hab hw hw' hm hk hδ hd he
  exact mem_iUnion.mpr ⟨i,w,w',hi,h₁,h₂⟩

theorem affineClash_net (hab : a < b) (D : ℝ) (hm : 2*B+1 ≤ (m:ℝ)) (hk : 1 ≤ k)
    (hδ : 0 < δ) (hd : δ ≤ 1/2) (he : meshRadius k ≤ δ) :
    affineClash a b B D δ ⊆
      ⋃ i : AffineNet m k, matchedDisjointHit a b B (5*δ) D (netTrack a b i) := by
  rintro X ⟨w,w',hw,hw',ha,hg,h₁,h₂⟩
  obtain ⟨i,hi⟩ := ha.cover hab hw hw' hm hk hδ hd he
  have hh := disjoint_graph_gap hab.le hab.le hw hw' hg
  exact mem_iUnion.mpr ⟨i,w,w',hi,hh,h₁,h₂⟩

theorem affine_net_bound (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3)
    (hab : a < b) (hm : 2*B+1 ≤ (m:ℝ)) (hk : 1 ≤ k)
    (hδ : 0 < δ) (hd : δ ≤ 1/2) (he : meshRadius k ≤ δ)
    (hf : ∀ p q : BraidSpace,
        ‖affineTrack p q a‖ ≤ (m:ℝ)+1 → ‖affineTrack p q b‖ ≤ (m:ℝ)+1 →
        (fieldPairLaw ν).real (matchedHit a b B (5*δ) D (affineTrack p q)) ≤ H) :
    (fieldPairLaw ν).real (affineMatch a b B D δ) ≤ Fintype.card (AffineNet m k)*H ∧
    (ν : Measure RationalField).real (affineClash a b B D δ) ≤ Fintype.card (AffineNet m k)*H := by
  have hh (i : AffineNet m k) :
      (fieldPairLaw ν).real (matchedHit a b B (5*δ) D (netTrack a b i)) ≤ H := by
    obtain ⟨ha,hb⟩ := netTrack_endpoints hab i
    exact hf _ _ ha hb
  exact ⟨finite_failure_union (affineMatch_net hab D hm hk hδ hd he) hh,
    finite_failure_union (affineClash_net hab D hm hk hδ hd he)
      (fun i => (hν.matched hr hab _ _ _ _).trans (hh i))⟩

end FPP3
