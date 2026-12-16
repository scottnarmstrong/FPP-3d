module

public import FPP3.Slots.Capacity
public import FPP3.Marks.Grid
public import FPP3.Pass.Triple
public import FPP3.Layer.Construction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Excluding the rare local failures near an entrance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable {W : ℕ} {R S : ℝ} (A : MarkGrid W R)
    (C : ∀ z, SlotChain ν g z H ε ζ Λ θ δ)

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem SlowBase.chain_exists (hν : SlowBase ν ρ)
    (hs : PortalScale g.W H ε ζ Λ θ) (hδ : 0 < δ) (hd : δ ≤ 1 / 2)
    (hf : SlowFastCrossing ν H ε ζ δ Λ) (hp : 0 < unitTail ν H) (z : BraidSpace) :
    Nonempty (SlotChain ν g z H ε ζ Λ θ δ) := by
  let L := fun o => hν.layer hs hδ hd hf hp o z
  obtain ⟨T,U,V,h⟩ := slot_stages (L (-4)) (L 3) (L (-1/2)) hp hδ
  exact ⟨⟨hs,_,_,_,T,U,V,h,V.meas⟩⟩

def SlotChain.alarm (T : SlotChain ν g z H ε ζ Λ θ δ) : Set RationalField :=
  {u | ¬PortalRegular u g.W z H θ} ∪ T.start.richᶜ

theorem SlotChain.alarm_meas (T : SlotChain ν g z H ε ζ Λ θ δ) : MeasurableSet T.alarm :=
  (portal_regular_closed g.W z H θ).measurableSet.compl.union T.meas.compl

theorem SlotChain.alarm_bound (T : SlotChain ν g z H ε ζ Λ θ δ)
    (h : ν.toMeasure.real {u | ¬PortalRegular u g.W z H θ} ≤ δ) :
    ν.toMeasure.real T.alarm ≤ 101 * δ :=
  (measureReal_union_le _ _).trans ((add_le_add h T.fail).trans_eq (by ring))

theorem SlotChain.silent (T : SlotChain ν g z H ε ζ Λ θ δ) (h : u ∉ T.alarm) :
    PortalRegular u g.W z H θ ∧ u ∈ T.start.rich :=
  ⟨of_not_not fun hn => h (.inl hn),of_not_not fun hn => h (.inr hn)⟩

noncomputable def MarkGrid.close (z : BraidSpace) : Finset BraidSpace :=
  A.centers.filter fun y => dist z y ≤ (W:ℝ)

def MarkGrid.warning (z : BraidSpace) : Set RationalField :=
  (C z).alarm ∪ ⋃ y ∈ A.close z, (C y).alarm

theorem MarkGrid.warning_meas (z : BraidSpace) : MeasurableSet (A.warning C z) :=
  (C z).alarm_meas.union ((A.close z).finite_toSet.measurableSet_biUnion
    fun y _ => (C y).alarm_meas)

theorem slot_alarm_loss {w : ℝ} (hw : 128 ≤ w) (hd : δ ≤ 1/w^60) :
    101 * δ + (10*w)^2 * (101*δ) ≤ 1 / w^50 := by
  have hw' : 1 ≤ w := by linarith
  have hh : 101 + (10*w)^2*101 ≤ w^10 := by
    have hh₁ := one_le_pow₀ hw' (n := 2)
    have hh₂ : 10201 ≤ w^8 :=
      le_trans (show (10201:ℝ) ≤ 128^2 by norm_num)
        ((pow_le_pow_left₀ (by norm_num) hw 2).trans (pow_le_pow_right₀ hw' (by decide)))
    rw [show (10:ℕ) = 8+2 by decide,pow_add]
    nlinarith only [hh₁,mul_le_mul_of_nonneg_right hh₂ (sq_nonneg w)]
  rw [← mul_assoc,← add_mul]
  exact (mul_le_mul_of_nonneg_left hd (by positivity)).trans
    ((mul_le_mul_of_nonneg_right hh (by positivity)).trans_eq (by field_simp))

theorem MarkGrid.warning_bound (hw : 128 ≤ W) (hd : 0 < δ) (hd' : δ ≤ 1/(W:ℝ)^60)
    (h : ∀ z, ν.toMeasure.real {u | ¬PortalRegular u g.W z H θ} ≤ δ) (z : BraidSpace) :
    ν.toMeasure.real (A.warning C z) ≤ 1 / (W:ℝ)^50 := by
  have hw' : (128:ℝ) ≤ W := by exact_mod_cast hw
  have hu : ν.toMeasure.real (⋃ y ∈ A.close z, (C y).alarm) ≤ (10*(W:ℝ))^2 * (101*δ) := by
    refine (measureReal_biUnion_finset_le (A.close z) _).trans
      ((Finset.sum_le_sum (fun y _ => (C y).alarm_bound (h y))).trans ?_)
    rw [Finset.sum_const,nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (A.neighbors z W (by linarith)) (by positivity)
  exact (measureReal_union_le _ _).trans ((add_le_add ((C z).alarm_bound (h z)) hu).trans
    (slot_alarm_loss hw' hd'))

end FPP3
