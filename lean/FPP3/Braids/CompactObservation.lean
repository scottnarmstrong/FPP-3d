module

public import FPP3.Braids.IndependentSections
public import FPP3.Braids.JointActionTests
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Combining countably many closed constraints on one compact witness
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}


def CompactObservation {Ω U : Type*} [MeasurableSpace Ω] [TopologicalSpace U]
    (L : Set U) (J : Ω → U → Prop) : Prop :=
  (∀ ω, IsClosed {z | J ω z}) ∧ ∀ K ⊆ L, IsCompact K → MeasurableSet {ω | ∃ z ∈ K, J ω z}

theorem CompactObservation.measurable (h : CompactObservation L J₁) (hL : IsCompact L) :
    MeasurableSet {ω | ∃ z ∈ L, J₁ ω z} := h.2 L (Subset.refl _) hL

theorem CompactObservation.all [Countable ι] [SecondCountableTopology U] [RegularSpace U]
    (hj : ∀ i, CompactObservation L (J i)) :
    CompactObservation L (fun ω z => ∀ i, J i ω z) := by
  refine ⟨fun ω => closed_all fun i => (hj i).1 ω,?_⟩
  intro K hK hk
  let T := ι × countableBasis U
  let E (i : T) := i.2.val
  let A (i : T) := {ω | ∃ z ∈ K ∩ closure i.2.val, J i.1 ω z}
  have he : {ω | ∃ z ∈ K, ∀ i, J i ω z} = compactTests K E A := by
    ext ω
    constructor
    · rintro ⟨z,hz,h⟩
      exact ⟨z,hz,fun i hi => ⟨z,⟨hz,subset_closure hi⟩,h i.1⟩⟩
    rintro ⟨z,hz,h⟩
    refine ⟨z,hz,?_⟩
    intro i
    by_contra hn
    have ho := ((hj i).1 ω).isOpen_compl
    obtain ⟨W,hW,hw,hh⟩ := (isBasis_countableBasis U).exists_closure_subset
      (ho.mem_nhds (show z ∈ _ from hn))
    obtain ⟨v,hv,hv'⟩ := h (i,⟨W,hW⟩) hw
    exact hh hv.2 hv'
  rw [he]
  refine compactTests_measurable hk (fun i => isOpen_of_mem_countableBasis i.2.property) ?_
  intro i
  exact (hj i.1).2 _ (inter_subset_left.trans hK) (hk.inter_right isClosed_closure)

theorem CompactObservation.and [SecondCountableTopology U] [RegularSpace U]
    (h₁ : CompactObservation L J₁) (h₂ : CompactObservation L J₂) :
    CompactObservation L (fun ω z => J₁ ω z ∧ J₂ ω z) := by
  let A : Bool → Ω → U → Prop := fun i => if i then J₂ else J₁
  have ha (i : Bool) : CompactObservation L (A i) := by
    cases i
    · exact h₁
    exact h₂
  simpa only [Bool.forall_bool,A,Bool.false_eq_true,ite_false,ite_true] using
    CompactObservation.all ha

theorem CompactObservation.closed {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [OpensMeasurableSpace Y] {T : Y → U → Prop} (ht : IsClosed {z : Y × U | T z.1 z.2})
    {g : Ω → Y} (hg : Measurable g) (L : Set U) : CompactObservation L (fun ω z => T (g ω) z) :=
  ⟨fun _ => ht.preimage (continuous_const.prodMk continuous_id),
    fun _ _ hk => hg (closed_witness (A := T) hk ht).measurableSet⟩

end FPP3
