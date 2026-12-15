module

public import FPP3.Braids.CompactSeparation
public import FPP3.Braids.PairedBound
public import FPP3.Braids.PairedEvents
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Finite positive expansions
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω J : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B A' B' : J → Set Ω} {D E : Set Ω} {ε : ℝ}

theorem paired_pullback [Countable J] [IsProbabilityMeasure P]
    {Ξ : Type*} [MeasurableSpace Ξ] {Q : Measure Ξ} [IsProbabilityMeasure Q]
    {V : Ω → Ξ} (hV : MeasurePreserving V P Q)
    {A B : J → Set Ξ} (hA : ∀ j, MeasurableSet (A j)) (hB : ∀ j, MeasurableSet (B j))
    (h : Q.real (commonEvent A B) ≤ (Q.prod Q).real (pairedEvent A B)) :
    P.real (commonEvent (fun j => V ⁻¹' A j) (fun j => V ⁻¹' B j)) ≤
      (P.prod P).real (pairedEvent (fun j => V ⁻¹' A j) (fun j => V ⁻¹' B j)) := by
  change P.real (V ⁻¹' commonEvent A B) ≤
    (P.prod P).real (Prod.map V V ⁻¹' pairedEvent A B)
  rw [measureReal_def,measureReal_def,
    hV.measure_preimage (commonEvent_measurable hA hB).nullMeasurableSet,
    (hV.prod hV).measure_preimage (pairedEvent_measurable hA hB).nullMeasurableSet]
  exact h

end FPP3

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω J : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A B A' B' : J → Set Ω} {D E : Set Ω} {ε : ℝ}
variable {ι I : Type*} {G H : J → Ω → ι → ℝ}
    {F F' : J → LowerCylinder ι}

def IgnoresInput {I X : Type*} (V : (I → ℝ) → X) (i : I) : Prop :=
  ∀ x y, (∀ k, k ≠ i → x k = y k) → V x = V y

def SeparateInputs {I X : Type*} (V W : (I → ℝ) → X) : Prop :=
  ∀ i, IgnoresInput V i ∨ IgnoresInput W i

theorem IgnoresInput.preimage {X : Type*} {V : (I → ℝ) → X} {i : I}
    (h : IgnoresInput V i) (E : Set X) : IgnoresCoordinate (V ⁻¹' E) i := by
  intro x y he hx
  exact mem_preimage.mpr ((h x y he) ▸ (mem_preimage.mp hx))

theorem SeparateInputs.witnesses {X : Type*} {V W : J → (I → ℝ) → X}
    (h : ∀ j, SeparateInputs (V j) (W j)) (E E' : J → Set X) :
    DisjointWitnesses (fun j => V j ⁻¹' E j) (fun j => W j ⁻¹' E' j) :=
  fun j i => (h j i).imp (fun h => h.preimage _) (fun h => h.preimage _)

def PositiveExpansion {Ω J ι : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (G H : J → Ω → ι → ℝ) : Prop :=
  ∃ (I : Type) (_ : Fintype I) (μ : I → Measure ℝ) (_ : ∀ i, IsProbabilityMeasure (μ i))
      (V : Ω → I → ℝ) (U W : J → (I → ℝ) → ι → ℝ),
    MeasurePreserving V P (Measure.pi μ) ∧
    (∀ j, Measurable (U j)) ∧ (∀ j, Measurable (W j)) ∧
    (∀ j, Monotone (U j)) ∧ (∀ j, Monotone (W j)) ∧
    (∀ j, SeparateInputs (U j) (W j)) ∧
    (∀ j, G j = U j ∘ V) ∧ (∀ j, H j = W j ∘ V)

theorem PositiveExpansion.measurable (h : PositiveExpansion P G H) :
    (∀ j, Measurable (G j)) ∧ (∀ j, Measurable (H j)) := by
  obtain ⟨I,hI,μ,hμ,V,U,W,hV,hu,hw,_,_,_,hG,hH⟩ := h
  exact ⟨fun j => (hG j).symm ▸ (hu j).comp hV.measurable,
    fun j => (hH j).symm ▸ (hw j).comp hV.measurable⟩

theorem monotone_lower_preimage {X Y : Type*} [Preorder X] [Preorder Y]
    {V : X → Y} {E : Set Y} (hV : Monotone V) (hE : IsLowerSet E) :
    IsLowerSet (V ⁻¹' E) :=
  fun _ _ h h' => hE (hV h) h'

theorem expanded_bound [Countable J] [Countable ι] [IsProbabilityMeasure P]
    (h : PositiveExpansion P G H) (F F' : J → LowerCylinder ι) :
    P.real (commonEvent (fun j => G j ⁻¹' cylinderPass (F j)) (fun j => H j ⁻¹' cylinderPass (F' j))) ≤
      (P.prod P).real (pairedEvent (fun j => G j ⁻¹' cylinderPass (F j)) (fun j => H j ⁻¹' cylinderPass (F' j))) := by
  obtain ⟨I,hI,μ,hμ,V,U,W,hV,hu,hw,hm,hm',hd,hG,hH⟩ := h
  have hA := fun j => hu j (cylinderPass_open (F j)).measurableSet
  have hB := fun j => hw j (cylinderPass_open (F' j)).measurableSet
  have ha := fun j => monotone_lower_preimage (hm j) (cylinderPass_lower (F j))
  have hb := fun j => monotone_lower_preimage (hm' j) (cylinderPass_lower (F' j))
  have he := SeparateInputs.witnesses hd (fun j => cylinderPass (F j))
    (fun j => cylinderPass (F' j))
  simp_rw [hG,hH]
  exact paired_pullback hV hA hB (paired_bound μ hA ha hB hb he)

end FPP3
