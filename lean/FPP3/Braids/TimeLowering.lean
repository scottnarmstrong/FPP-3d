module

public import FPP3.Braids.RationalRestriction
public import FPP3.Braids.SpatialLowering
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Preserving all cost slices outside a lowering interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}

theorem partition_restrict {S : Set ℚ} (hS : ∀ l ∈ S, a ≤ (l:ℝ) ∧ (l:ℝ) ≤ b)
    {L : List ℚ} (hL : PathPartition S s t L) (X : RationalField)
    (w : RationalTrajectory) :
    partitionCost (restrictRational a b X) w s L = partitionCost X w s L := by
  induction L generalizing s with
  | nil => simp [partitionCost]
  | cons u L ih =>
    rw [PathPartition] at hL
    have hu := (partition_ends hL.2.2).1
    have he := restrictRational_eq (i := rationalStep s u hL.2.1)
      (hS _ hL.1).1 (hS _ hu).2 X
    rw [partitionCost,partitionCost,linkCost_strict _ _ hL.2.1,linkCost_strict _ _ hL.2.1,
      he,ih hL.2.2]

theorem action_restrict {S : Set ℚ} (hS : ∀ l ∈ S, a ≤ (l:ℝ) ∧ (l:ℝ) ≤ b)
    (X : RationalField) (w : RationalTrajectory) (s t : ℚ) (c : ℝ) :
    ActionLe (restrictRational a b X) w S s t c ↔ ActionLe X w S s t c := by
  unfold ActionLe
  exact forall_congr' fun L => forall_congr' fun hL => by rw [partition_restrict hS hL]

theorem actionHit_restrict (ha : a ≤ (s:ℝ)) (hb : (t:ℝ) ≤ b)
    (K : Set RationalTrajectory) (c : ℝ) :
    restrictRational a b ⁻¹' actionHit K (Icc s t) s t c = actionHit K (Icc s t) s t c := by
  have he (l : ℚ) (hl : l ∈ Icc s t) : a ≤ (l:ℝ) ∧ (l:ℝ) ≤ b :=
    ⟨ha.trans (by exact_mod_cast hl.1),(by exact_mod_cast hl.2 : (l:ℝ) ≤ t).trans hb⟩
  ext X
  unfold actionHit
  simp only [mem_preimage,mem_ofPred_eq,action_restrict he]

theorem two_restrictions (hi : RationalIndependent ν)
    (hd : Disjoint (Ioo a b) (Ioo c d)) :
    IndepFun (restrictRational a b) (restrictRational c d) (ν : Measure RationalField) := by
  let α : Bool → ℝ := fun i => if i then c else a
  let β : Bool → ℝ := fun i => if i then d else b
  have he : Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i)) := by
    intro i j hij
    cases i <;> cases j
    · exact (hij rfl).elim
    · exact hd
    · exact hd.symm
    · exact (hij rfl).elim
  exact (hi Bool α β he).indepFun (by decide : false ≠ true)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {Y : RationalField} {A' : Set RationalField}
variable {S' : Set ℚ}
attribute [local instance] rational_polish
variable {R : ProbabilityMeasure (RationalField × RationalField)}
variable {i : RationalStep} {r : BraidPair}

def SameTimeExterior (a b : ℝ) (X Y : RationalField) : Prop :=
  ∀ i, Disjoint (Ioo a b) (Ioo (stepStart i) (stepEnd i)) → X i = Y i

theorem Lowering.time_threshold (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hi : RationalIndependent ν) (ha : restrictRational a b ⁻¹' A = A)
    (hd : Disjoint (Ioo a b) (Ioo (stepStart i) (stepEnd i)))
    (r : BraidPair) (q : ℝ) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.1 i r ≤ q ↔ z.2 i r ≤ q := by
  let D := {X : RationalField | X i r ≤ q}
  have hm : MeasurableSet D :=
    (isClosed_le (continuous_rational_eval i r) continuous_const).measurableSet
  have he : restrictRational (stepStart i) (stepEnd i) ⁻¹' D = D := by
    ext X
    exact iff_of_eq (congrArg (fun F : BraidSlice => F r ≤ q)
      (restrictRational_eq (i := i) le_rfl le_rfl X))
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp (two_restrictions hi hd) A D hA hm
  rw [ha,he] at hh
  exact h.agreement hA hp hm (fun X Y hxy hy => (hxy i r).trans hy) hh

theorem Lowering.time_slice (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hi : RationalIndependent ν) (ha : restrictRational a b ⁻¹' A = A)
    (hd : Disjoint (Ioo a b) (Ioo (stepStart i) (stepEnd i))) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.1 i = z.2 i := by
  have he (n : ℕ) (q : ℚ) := h.time_threshold hA hp hi ha hd (denseSeq BraidPair n) q
  filter_upwards [ae_all_iff.mpr (fun n => ae_all_iff.mpr (he n)),h.2.2] with z hz hle
  ext r
  refine (denseRange_denseSeq BraidPair).induction_on r
    (isClosed_eq (z.1 i).continuous (z.2 i).continuous) ?_
  intro n
  refine le_antisymm ?_ (hle i _)
  by_contra! h'
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn h'
  exact hq'.not_ge ((hz n q).mpr hq.le)

theorem Lowering.time_exterior (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hi : RationalIndependent ν) (ha : restrictRational a b ⁻¹' A = A) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), SameTimeExterior a b z.1 z.2 :=
  ae_all_iff.mpr fun _ => ae_all_iff.mpr fun hd => h.time_slice hA hp hi ha hd

end FPP3
