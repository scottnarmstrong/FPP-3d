module

public import FPP3.Braids.SpatialLowering
public import FPP3.Braids.TimeLowering
public import Mathlib.Probability.Kernel.Disintegration.StandardBorel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Local lowering kernels, exterior invariance and density bounds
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
attribute [local instance] rational_polish
variable {R : ProbabilityMeasure (RationalField × RationalField)}

def LocalLowering (ν : ProbabilityMeasure RationalField) (A : Set RationalField)
    (a b : ℝ) (E : Set BraidSpace) (R : ProbabilityMeasure (RationalField × RationalField)) : Prop :=
  Lowering ν A R ∧
    ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.2 ∈ A ∧
      SameTimeExterior a b z.1 z.2 ∧ SameSpatialActions E z.1 z.2

theorem local_lowering (hν : RationalAssociated ν) (hi : RationalIndependent ν)
    (hsp : RationalSpatialIndependence ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (hA : MeasurableSet[spatialActionInfo E₁] A) (ha : restrictRational a b ⁻¹' A = A)
    (hl : LowerField A) (hp : (ν : Measure RationalField) A ≠ 0) :
    ∃ R, LocalLowering ν A a b E₂ R := by
  have hm := spatialActionInfo_le E₁ _ hA
  obtain ⟨R,hr⟩ := field_lowering hν hm hl hp
  exact ⟨R,hr,(hr.conditioned hm hp).and
    ((hr.time_exterior hm hp hi ha).and (hr.spatial hm hp hsp hA hδ hd hE))⟩

theorem compact_local_lowering (hν : RationalAssociated ν) (hi : RationalIndependent ν)
    (hsp : RationalSpatialIndependence ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (hst : s < t) (ha : a ≤ (s:ℝ)) (hb : (t:ℝ) ≤ b)
    (hH : 0 ≤ H) (hK : IsCompact K) (hk : K ⊆ pathWindow (Icc s t) E₁ B H)
    (hp : (ν : Measure RationalField) (actionHit K (Icc s t) s t c) ≠ 0) :
    ∃ R, LocalLowering ν (actionHit K (Icc s t) s t c) a b E₂ R :=
  local_lowering hν hi hsp hδ hd hE (actionHit_spatial hst hH hK hk c)
    (actionHit_restrict ha hb K c) (actionHit_lower _ _ _ _ _) hp

@[instance_reducible]
def agreementInfo {Ω : Type*} [MeasurableSpace (Ω × Ω)] (R : Measure (Ω × Ω)) :
    MeasurableSpace Ω where
  MeasurableSet' A := ∀ᵐ z ∂R, z.1 ∈ A ↔ z.2 ∈ A
  measurableSet_empty := Eventually.of_forall fun _ => Iff.rfl
  measurableSet_compl := fun _ h => h.mono fun _ hz => not_congr hz
  measurableSet_iUnion := by
    intro f h
    filter_upwards [ae_all_iff.mpr h] with z hz
    rw [mem_iUnion,mem_iUnion]
    exact exists_congr hz

def outsideEvents (a b : ℝ) : Set (Set RationalField) :=
  {A | ∃ i, Disjoint (Ioo a b) (Ioo (stepStart i) (stepEnd i)) ∧
    ∃ B : Set BraidSlice, MeasurableSet B ∧ A = (fun X => X i) ⁻¹' B}

@[instance_reducible]
def exteriorInfo (a b : ℝ) (E : Set BraidSpace) : MeasurableSpace RationalField :=
  MeasurableSpace.generateFrom (outsideEvents a b) ⊔ spatialActionInfo E

theorem exteriorInfo_le (a b : ℝ) (E : Set BraidSpace) :
    exteriorInfo a b E ≤ inferInstanceAs (MeasurableSpace RationalField) := by
  refine sup_le (MeasurableSpace.generateFrom_le ?_) (spatialActionInfo_le E)
  rintro A ⟨i,_,B,hB,rfl⟩
  exact measurable_pi_apply i hB

theorem LocalLowering.exterior (h : LocalLowering ν A a b E R) :
    exteriorInfo a b E ≤ agreementInfo (R : Measure (RationalField × RationalField)) := by
  refine sup_le (MeasurableSpace.generateFrom_le ?_) (MeasurableSpace.generateFrom_le ?_)
  · rintro B ⟨i,hi,D,_,rfl⟩
    exact h.2.mono fun z hz => by
      change z.1 i ∈ D ↔ z.2 i ∈ D
      rw [hz.2.1 i hi]
  · rintro B ⟨s,t,B,H,c,K,hst,_,_,hk,rfl⟩
    refine h.2.mono fun z hz => ?_
    constructor
    · rintro ⟨w,hw,ha⟩
      exact ⟨w,hw,(hz.2.2 s t hst B H w (hk hw) c).mp ha⟩
    · rintro ⟨w,hw,ha⟩
      exact ⟨w,hw,(hz.2.2 s t hst B H w (hk hw) c).mpr ha⟩

theorem LocalLowering.exterior_law (h : LocalLowering ν A a b E R)
    (hB : MeasurableSet[exteriorInfo a b E] A') :
    ((ν : Measure RationalField)[|A]) A' = (ν : Measure RationalField) A' := by
  have hm := exteriorInfo_le a b E _ hB
  rw [← h.1.1.measure_preimage hm.nullMeasurableSet,← h.1.2.1.measure_preimage hm.nullMeasurableSet]
  apply measure_congr
  exact (show ∀ᵐ z ∂(R : Measure (RationalField × RationalField)), z.1 ∈ A' ↔ z.2 ∈ A'
    from h.exterior A' hB).mono fun _ hz => propext hz.symm

theorem LocalLowering.exterior_independent (h : LocalLowering ν A a b E R)
    (hB : MeasurableSet[exteriorInfo a b E] A') (hA : MeasurableSet A) :
    (ν : Measure RationalField) (A ∩ A') = (ν : Measure RationalField) A * (ν : Measure RationalField) A' := by
  rw [← cond_mul_eq_inter hA,h.exterior_law hB,mul_comm]

theorem LocalLowering.exterior_density (h : LocalLowering ν A a b E R)
    (hB : MeasurableSet[exteriorInfo a b E] A') (hA : MeasurableSet A)
    (D : Set RationalField) :
    (((ν : Measure RationalField)[|A])[|A']) D ≤
      ((ν : Measure RationalField) A)⁻¹ * ((ν : Measure RationalField)[|A']) D := by
  have hm := exteriorInfo_le a b E _ hB
  rw [cond_apply hm,cond_apply hm,h.exterior_law hB,cond_apply hA,mul_left_comm]
  exact mul_le_mul_of_nonneg_left
    (mul_le_mul_of_nonneg_left (measure_mono inter_subset_right) zero_le) zero_le

theorem Lowering.kernel (h : Lowering ν A R) :
    (ν : Measure RationalField) ⊗ₘ (R : Measure (RationalField × RationalField)).condKernel = (R : Measure (RationalField × RationalField)) := by
  have he : (R : Measure (RationalField × RationalField)).fst = (ν : Measure RationalField) := h.1.map_eq
  exact he ▸ Measure.disintegrate (R : Measure (RationalField × RationalField)) (R : Measure (RationalField × RationalField)).condKernel

theorem compact_lowering_kernel (hν : RationalAssociated ν) (hi : RationalIndependent ν)
    (hsp : RationalSpatialIndependence ν) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (hst : s < t) (ha : a ≤ (s:ℝ)) (hb : (t:ℝ) ≤ b)
    (hH : 0 ≤ H) (hK : IsCompact K) (hk : K ⊆ pathWindow (Icc s t) E₁ B H)
    (hp : (ν : Measure RationalField) (actionHit K (Icc s t) s t c) ≠ 0) :
    ∃ (R : ProbabilityMeasure (RationalField × RationalField))
      (κ : Kernel RationalField RationalField),
      IsMarkovKernel κ ∧ (ν : Measure RationalField) ⊗ₘ κ = (R : Measure (RationalField × RationalField)) ∧
      LocalLowering ν (actionHit K (Icc s t) s t c) a b E₂ R ∧
      ∀ C, MeasurableSet[exteriorInfo a b E₂] C → ∀ D,
        ((((ν : Measure RationalField)[|actionHit K (Icc s t) s t c])[|C]) D) ≤
          ((ν : Measure RationalField) (actionHit K (Icc s t) s t c))⁻¹ * ((ν : Measure RationalField)[|C]) D := by
  obtain ⟨R,hr⟩ := compact_local_lowering hν hi hsp hδ hd hE hst ha hb hH hK hk hp
  exact ⟨R,_,inferInstanceAs (IsMarkovKernel (R : Measure (RationalField × RationalField)).condKernel),
    hr.1.kernel,hr,fun _ hm => hr.exterior_density hm (actionHit_measurable hK _ _ _ _)⟩

end FPP3
