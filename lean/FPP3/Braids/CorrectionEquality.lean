module

public import FPP3.Braids.AffineInvariance
public import FPP3.Braids.RationalNormalization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lifting closed one-point conditions to an entire spatial slice
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ}

theorem separable_ae_closed {Ω E : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [TopologicalSpace E] [SeparableSpace E] [Nonempty E]
    {p : Ω → E → Prop} (hc : ∀ ω, IsClosed {z | p ω z})
    (hp : ∀ z, ∀ᵐ ω ∂P, p ω z) :
    ∀ᵐ ω ∂P, ∀ z, p ω z := by
  filter_upwards [ae_all_iff.mpr (fun n => hp (denseSeq E n))] with ω hω
  exact fun z => (denseRange_denseSeq E).induction_on z (hc ω) hω

theorem correction_origin_map (i : RationalStep) (x y : BraidSpace) :
    ∃ v w : BraidSpace, ∀ X : RationalField, rationalCorrection i X (x,y) =
      rationalOrigin i (affineRational v w X) := by
  let w := (stepSize i)⁻¹ • (y - x)
  let v := x - stepStart i • w
  refine ⟨v,w,fun X => ?_⟩
  have h₁ : v + stepStart i • w = x := sub_add_cancel _ _
  have h₂ : v + stepEnd i • w = y := by
    change x - stepStart i • w + stepEnd i • w = y
    rw [sub_add_eq_add_sub,add_sub_assoc,← sub_smul]
    change x + stepSize i • ((stepSize i)⁻¹ • (y-x)) = y
    rw [smul_inv_smul₀ (stepSize_pos i).ne',add_sub_cancel]
  have he := affineRational_correction v w X i 0 0
  rw [h₁,h₂,zero_add,zero_add] at he
  rw [← he]
  simp [rationalCorrection,kinetic,rationalOrigin]
  rfl

theorem rationalCorrection_ae_forall (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (i : RationalStep) {S : Set ℝ} (hc : IsClosed S)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), rationalOrigin i X ∈ S) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ z : BraidPair, rationalCorrection i X z ∈ S := by
  apply separable_ae_closed
  · intro X
    exact hc.preimage ((rationalCorrection_continuous i).comp
      (continuous_const.prodMk continuous_id))
  · rintro ⟨x,y⟩
    obtain ⟨v,w,he⟩ := correction_origin_map i x y
    filter_upwards [(affineRational_preserves ht hs v w).quasiMeasurePreserving.ae h] with X hX
    rw [he]
    exact hX

end FPP3
