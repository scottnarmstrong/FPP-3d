module

public import FPP3.Braids.ExteriorSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reconstructing exterior data from the earlier band and the common exterior
-/

@[expose] public section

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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}
variable {ι : Type}


@[instance_reducible]
noncomputable def splitRest (u v : ℝ) (E : Set BraidSpace) (s t : ℚ) :
    MeasurableSpace RationalField := (exteriorInfo u v E ⊓ restInfo s t) ⊔ bandInfo s t

theorem splitRest_left (ha : MeasurableSet[exteriorInfo u v E] A)
    (hb : MeasurableSet[restInfo s t] A) : MeasurableSet[splitRest u v E s t] A :=
  (le_sup_left : exteriorInfo u v E ⊓ restInfo s t ≤ splitRest u v E s t) _ ⟨ha,hb⟩

theorem splitRest_right (ha : MeasurableSet[bandInfo s t] A) :
    MeasurableSet[splitRest u v E s t] A :=
  (le_sup_right : bandInfo s t ≤ splitRest u v E s t) _ ha

theorem splitRest_action (hab : a < b) (s t : ℚ) (u v : ℝ) (E : Set BraidSpace) :
    VisibleAction (fieldView (splitRest u v E s t)) E a b := by
  refine visible_action_pieces (s:=s) (t:=t) hab ?_
  intro i j _ hij _ h B H hH K hK hk c
  rw [← or_assoc] at h
  rcases h with h | ⟨hl,hr⟩
  · exact splitRest_left ((le_sup_right : spatialActionInfo E ≤ exteriorInfo u v E) _
      (actionHit_spatial hij hH hK hk c)) (restInfo_action (band_disjoint h) _ _ hH K hK hk c)
  exact splitRest_right ⟨_,actionHit_measurable hK (Icc i j) i j c,
    actionHit_restrict (by exact_mod_cast hl : (s:ℝ) ≤ i)
      (by exact_mod_cast hr : (j:ℝ) ≤ t) K c⟩

theorem splitRest_slice (hab : a < b) (hd : Disjoint (Ioo u v) (Ioo (a:ℝ) b))
    (s t : ℚ) (E : Set BraidSpace) :
    VisibleSlice (fieldView (splitRest u v E s t)) a b hab := by
  refine slice_pieces (s:=s) (t:=t) hab ?_
  intro i j hi hij hj h A hA
  rw [← or_assoc] at h
  rcases h with h | ⟨hl,hr⟩
  · have he : Disjoint (Ioo u v) (Ioo (i:ℝ) j) :=
      hd.mono_right (Ioo_subset_Ioo (by exact_mod_cast hi) (by exact_mod_cast hj))
    exact splitRest_left
      ((le_sup_left : MeasurableSpace.generateFrom (outsideEvents u v) ≤ exteriorInfo u v E)
        _ (MeasurableSpace.measurableSet_generateFrom ⟨rationalStep i j hij,he,A,hA,rfl⟩))
      (restInfo_evaluation (i:=rationalStep i j hij) (band_disjoint h) hA)
  exact splitRest_right (bandInfo_evaluation (i:=rationalStep i j hij)
    (by exact_mod_cast hl : (s:ℝ) ≤ i) (by exact_mod_cast hr : (j:ℝ) ≤ t) hA)

theorem exteriorInfo_rest (u v : ℝ) (E : Set BraidSpace) (s t : ℚ) :
    exteriorInfo u v E ≤ fieldView (splitRest u v E s t) := by
  refine sup_le (MeasurableSpace.generateFrom_le ?_) (MeasurableSpace.generateFrom_le ?_)
  · rintro _ ⟨⟨⟨a,b⟩,hab⟩,hd,A,hA,rfl⟩
    exact splitRest_slice hab hd s t E hA
  rintro _ ⟨a,b,B,H,c,K,hab,hH,hK,hk,rfl⟩
  exact splitRest_action hab s t u v E B H hH K hK hk c

theorem exteriorInfo_rest_ae (hν : MomentLimit ν)
    (hA : MeasurableSet[exteriorInfo u v E] A) (s t : ℚ) :
    ∃ B, MeasurableSet[splitRest u v E s t] B ∧ A =ᵐ[(ν : Measure RationalField)] B := by
  obtain ⟨B,hB,he⟩ := exteriorInfo_rest u v E s t _ hA
  exact ⟨B,hB,hν.1.1.1.mono fun X hX => propext (he X hX)⟩

end FPP3
