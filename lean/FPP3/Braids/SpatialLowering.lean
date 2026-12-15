module

public import FPP3.Braids.ContinuumAssociation
public import FPP3.Braids.ContinuumPairs
public import FPP3.Braids.OrderedCoupling
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Ordering fields while preserving exterior path actions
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
variable {S' : Set ℚ}

theorem FieldLe.link (h : FieldLe X Y) (w : RationalTrajectory) (s t : ℚ) :
    linkCost X w s t ≤ linkCost Y w s t := by
  by_cases hs : s < t
  · rw [linkCost_strict X w hs,linkCost_strict Y w hs]
    exact h _ _
  · simp [linkCost,hs]

theorem FieldLe.partition (h : FieldLe X Y) (w : RationalTrajectory) (s : ℚ) (L : List ℚ) :
    partitionCost X w s L ≤ partitionCost Y w s L := by
  induction L generalizing s with
  | nil => simp [partitionCost]
  | cons u L ih =>
    rw [partitionCost,partitionCost]
    exact add_le_add (h.link w s u) (ih u)

theorem FieldLe.action (h : FieldLe X Y) (ha : ActionLe Y w S' s t c) :
    ActionLe X w S' s t c :=
  fun L hL => (h.partition w s L).trans (ha L hL)

theorem actionHit_lower (K : Set RationalTrajectory) (S' : Set ℚ) (s t : ℚ) (c : ℝ) :
    LowerField (actionHit K S' s t c) := by
  rintro X Y h ⟨w,hw,ha⟩
  exact ⟨w,hw,h.action ha⟩

theorem actionLe_relax (hc : c ≤ d) (ha : ActionLe X w S' s t c) :
    ActionLe X w S' s t d :=
  fun L hL => (ha L hL).trans hc

theorem actionLe_rational (X : RationalField) (w : RationalTrajectory)
    (S' : Set ℚ) (s t : ℚ) (c : ℝ) :
    ActionLe X w S' s t c ↔ ∀ r : ℚ, c < r → ActionLe X w S' s t r := by
  constructor
  · exact fun h _ hr => actionLe_relax hr.le h
  · intro h L hL
    by_contra! h'
    obtain ⟨r,hr,hr'⟩ := exists_rat_btwn h'
    exact hr'.not_ge (h r hr L hL)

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

def Lowering (ν : ProbabilityMeasure RationalField) (A : Set RationalField)
    (R : ProbabilityMeasure (RationalField × RationalField)) : Prop :=
  MeasurePreserving Prod.fst (R : Measure (RationalField × RationalField)) (ν : Measure RationalField) ∧
  MeasurePreserving Prod.snd (R : Measure (RationalField × RationalField)) ((ν : Measure RationalField)[|A]) ∧
  ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), FieldLe z.2 z.1

theorem field_lowering (hν : RationalAssociated ν) (hA : MeasurableSet A)
    (ha : LowerField A) (hp : (ν : Measure RationalField) A ≠ 0) :
    ∃ R, Lowering ν A R := by
  obtain ⟨R,hf,hs,hh⟩ := condition_order_coupling orderObservations_continuous hν hA
    (lowerField_iff.mp ha) hp
  exact ⟨R,hf,hs,hh.mono fun _ he => orderObservations_le.mp he⟩

theorem Lowering.conditioned (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.2 ∈ A := by
  let : IsProbabilityMeasure ((ν : Measure RationalField)[|A]) := cond_isProbabilityMeasure hp
  have he : ∀ᵐ X ∂((ν : Measure RationalField)[|A]), X ∈ A :=
    (mem_ae_iff_prob_eq_one hA).mpr (cond_apply_self hp (measure_ne_top _ _))
  exact h.2.1.quasiMeasurePreserving.ae he

theorem Lowering.agreement (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hB : MeasurableSet A') (hb : LowerField A')
    (hi : (ν : Measure RationalField) (A ∩ A') = (ν : Measure RationalField) A * (ν : Measure RationalField) A') :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.1 ∈ A' ↔ z.2 ∈ A' := by
  have hc : ((ν : Measure RationalField)[|A]) A' = (ν : Measure RationalField) A' := by
    rw [cond_apply hA,hi,← mul_assoc,ENNReal.inv_mul_cancel hp (measure_ne_top _ _),one_mul]
  have hs : (Prod.fst ⁻¹' A') ≤ᵐ[(R : Measure (RationalField × RationalField))] (Prod.snd ⁻¹' A') :=
    h.2.2.mono fun z hz => hb _ _ hz
  have he : (R : Measure (RationalField × RationalField)) (Prod.snd ⁻¹' A') ≤ (R : Measure (RationalField × RationalField)) (Prod.fst ⁻¹' A') := by
    rw [h.1.measure_preimage hB.nullMeasurableSet,h.2.1.measure_preimage hB.nullMeasurableSet,hc]
  exact (ae_eq_of_ae_subset_of_measure_ge hs he (measurable_fst hB).nullMeasurableSet
    (measure_ne_top _ _)).mono fun _ hz => iff_of_eq hz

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

theorem actionLe_of_basis
    (h : ∀ U : countableBasis RationalTrajectory, w ∈ U.val →
      X ∈ actionHit (K ∩ closure U.val) S' s t c) :
    ActionLe X w S' s t c := by
  by_contra hn
  have ho := (actionLe_closed_path X S' s t c).isOpen_compl
  obtain ⟨U,hU,hu,h'⟩ := (isBasis_countableBasis RationalTrajectory).exists_closure_subset
    (ho.mem_nhds (show w ∈ _ from hn))
  obtain ⟨u,hk,ha⟩ := h ⟨U,hU⟩ hu
  exact h' hk.2 ha

theorem actionLe_iff_basis (hw : w ∈ K) (X : RationalField)
    (S' : Set ℚ) (s t : ℚ) (c : ℝ) :
    ActionLe X w S' s t c ↔
      ∀ U : countableBasis RationalTrajectory, w ∈ U.val →
        X ∈ actionHit (K ∩ closure U.val) S' s t c :=
  ⟨fun h _ hU => ⟨w,⟨hw,subset_closure hU⟩,h⟩,actionLe_of_basis⟩

theorem simultaneous_actions (K : Set RationalTrajectory) (S' : Set ℚ) (s t : ℚ)
    (h : ∀ U : countableBasis RationalTrajectory, ∀ q : ℚ,
      X ∈ actionHit (K ∩ closure U.val) S' s t q ↔
      Y ∈ actionHit (K ∩ closure U.val) S' s t q) :
    ∀ w ∈ K, ∀ c : ℝ, ActionLe X w S' s t c ↔ ActionLe Y w S' s t c := by
  intro w hw c
  rw [actionLe_rational X,actionLe_rational Y]
  exact forall_congr' fun q => forall_congr' fun _ => by
    rw [actionLe_iff_basis hw X,actionLe_iff_basis hw Y]
    exact forall_congr' fun U => forall_congr' fun _ => h U q

theorem ae_simultaneous_actions {R : Measure (RationalField × RationalField)}
    (K : Set RationalTrajectory) (S' : Set ℚ) (s t : ℚ)
    (h : ∀ U : countableBasis RationalTrajectory, ∀ q : ℚ, ∀ᵐ z ∂R,
      z.1 ∈ actionHit (K ∩ closure U.val) S' s t q ↔
      z.2 ∈ actionHit (K ∩ closure U.val) S' s t q) :
    ∀ᵐ z ∂R, ∀ w ∈ K, ∀ c : ℝ, ActionLe z.1 w S' s t c ↔ ActionLe z.2 w S' s t c := by
  filter_upwards [ae_all_iff.mpr (fun U => ae_all_iff.mpr (h U))] with z hz
  exact simultaneous_actions K S' s t hz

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

def SameSpatialActions (E : Set BraidSpace) (X Y : RationalField) : Prop :=
  ∀ s t : ℚ, s < t → ∀ B H : ℝ, ∀ w ∈ pathWindow (Icc s t) E B H, ∀ c : ℝ,
    ActionLe X w (Icc s t) s t c ↔ ActionLe Y w (Icc s t) s t c

theorem Lowering.spatial_window (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hsp : RationalSpatialIndependence ν) (ha : MeasurableSet[spatialActionInfo E₁] A)
    (hδ : 0 < δ) (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (hst : s < t) (B : ℝ) (hH : 0 ≤ H) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), ∀ w ∈ pathWindow (Icc s t) E₂ B H, ∀ c : ℝ,
      ActionLe z.1 w (Icc s t) s t c ↔ ActionLe z.2 w (Icc s t) s t c := by
  apply ae_simultaneous_actions
  intro U q
  have hc := (pathWindow_compact hE (Icc s t) B H).inter_right
    (isClosed_closure (s := U.val))
  have hi := hsp E₁ E₂ δ hδ hd
  have he := (indep_iff_forall_indepSet _).mp hi A _ ha
    (actionHit_spatial hst hH hc inter_subset_left q)
  exact h.agreement hA hp (actionHit_measurable hc _ _ _ _)
    (actionHit_lower _ _ _ _ _) he.measure_inter_eq_mul

theorem Lowering.spatial (h : Lowering ν A R) (hA : MeasurableSet A)
    (hp : (ν : Measure RationalField) A ≠ 0)
    (hsp : RationalSpatialIndependence ν) (ha : MeasurableSet[spatialActionInfo E₁] A)
    (hδ : 0 < δ) (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂) :
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), SameSpatialActions E₂ z.1 z.2 := by
  have hh (s t : ℚ) (hst : s < t) (n : ℕ) :=
    h.spatial_window hA hp hsp ha hδ hd hE hst n (Nat.cast_nonneg n)
  filter_upwards [ae_all_iff.mpr (fun s => ae_all_iff.mpr (fun t =>
    ae_all_iff.mpr (fun hst => ae_all_iff.mpr (hh s t hst))))] with z hz
  intro s t hst B H w hw c
  obtain ⟨n,hn⟩ := exists_nat_ge (max B H)
  exact hz s t hst n w (pathWindow_mono ((le_max_left _ _).trans hn)
    ((le_max_right _ _).trans hn) hw) c

end FPP3
