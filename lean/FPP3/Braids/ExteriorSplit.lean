module

public import FPP3.Braids.BandExterior
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exterior events belong to the split information on composing fields
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


theorem splitExterior_slice (hab : a < b) (hd : Disjoint (Ioo u v) (Ioo (a:ℝ) b))
    (s t : ℚ) (E : Set BraidSpace) :
    VisibleSlice (fieldView (splitExterior u v E s t)) a b hab := by
  refine slice_pieces (s:=s) (t:=t) hab ?_
  intro i j hi hij hj h A hA
  rw [← or_assoc] at h
  rcases h with h | ⟨hl,hr⟩
  · exact splitExterior_right
      (restInfo_evaluation (i:=rationalStep i j hij) (band_disjoint h) hA)
  refine splitExterior_left ?_
    (bandInfo_evaluation (i:=rationalStep i j hij)
      (by exact_mod_cast hl : (s:ℝ) ≤ i) (by exact_mod_cast hr : (j:ℝ) ≤ t) hA)
  have he : Disjoint (Ioo u v) (Ioo (i:ℝ) j) :=
    hd.mono_right (Ioo_subset_Ioo (by exact_mod_cast hi) (by exact_mod_cast hj))
  exact (le_sup_left : MeasurableSpace.generateFrom (outsideEvents u v) ≤ exteriorInfo u v E)
    _ (MeasurableSpace.measurableSet_generateFrom ⟨rationalStep i j hij,he,A,hA,rfl⟩)

theorem exteriorInfo_split (u v : ℝ) (E : Set BraidSpace) (s t : ℚ) :
    exteriorInfo u v E ≤ fieldView (splitExterior u v E s t) := by
  refine sup_le (MeasurableSpace.generateFrom_le ?_) (MeasurableSpace.generateFrom_le ?_)
  · rintro _ ⟨⟨⟨a,b⟩,hab⟩,hd,A,hA,rfl⟩
    exact splitExterior_slice hab hd s t E hA
  rintro _ ⟨a,b,B,H,c,K,hab,hH,hK,hk,rfl⟩
  exact splitExterior_action hab s t u v E B H hH K hK hk c

theorem exteriorInfo_split_ae (hν : MomentLimit ν)
    (hA : MeasurableSet[exteriorInfo u v E] A) (s t : ℚ) :
    ∃ B, MeasurableSet[splitExterior u v E s t] B ∧ A =ᵐ[(ν : Measure RationalField)] B := by
  obtain ⟨B,hB,he⟩ := exteriorInfo_split u v E s t _ hA
  exact ⟨B,hB,hν.1.1.1.mono fun X hX => propext (he X hX)⟩

end FPP3
