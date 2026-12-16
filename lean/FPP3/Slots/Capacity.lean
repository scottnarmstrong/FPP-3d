module

public import FPP3.Slots.Multiplicity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A bound on the measure transported by a change
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable {Z : Finset BraidSpace} {N Q : ℕ} {j : Fin N} {U V : Set (Fin M → RationalField)}
    (r : SlotRow g Z M N)

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem SlotRow.charge_one (C : SlotChain ν g (a : BraidSpace) H ε ζ Λ θ δ)
    (ha : a ∈ Z) (ht : r.tags.tag ⟨a,ha⟩ = C.tag)
    (hQ : 100 ≤ Q) (hp : 16/(Q:ℝ) ≤ unitTail ν H)
    (hV : MeasurableSet V) (hs : ∀ X ∈ U, ∀ Y, r.move j X Y → Y ∈ V)
    (i : Fin M) :
    (P).real (U ∩ r.useAt j i ⟨a,ha⟩) ≤
      2 * (Q:ℝ) * (P).real (V ∩ r.outAt j i ⟨a,ha⟩) := by
  have hq : (0:ℝ) < Q := by exact_mod_cast (show 0 < Q by omega)
  refine le_trans (measureReal_mono ?_) (C.mid.charge i (hV.inter (r.out_meas _ _ _))
    (C.mid.inv_le hq hp))
  rintro X ⟨hx,hu⟩
  have he : C.tag.atStep X i := ht ▸ hu.2.2
  refine SlotStage.likely (C.rich he) ?_
  intro v hv
  have hh := C.test_shift he hv
  exact ⟨hs _ hx _ ⟨i,⟨a,ha⟩,hu,hh⟩,r.out hu hh⟩

theorem SlotRow.capacity (C : ∀ z, SlotChain ν g z H ε ζ Λ θ δ)
    (ht : ∀ z : ↥Z, r.tags.tag z = (C z).tag)
    (hQ : 100 ≤ Q) (hp : 16/(Q:ℝ) ≤ unitTail ν H)
    (hbox : ∀ w, (Finset.univ.filter fun i => r.plan.box i = w).card ≤ Q^20) :
    (r.moves ν.toMeasure).capacity ((Q:ℝ)^30) := by
  intro j U V _ hV _ hl _ hs
  have hq : (100 : ℝ) ≤ Q := by exact_mod_cast hQ
  have hcov : U ⊆ ⋃ i, ⋃ z, U ∩ r.useAt j i z := by
    intro X hx
    obtain ⟨i,z,hu⟩ := r.use_exists (hl hx)
    exact mem_iUnion.mpr ⟨i,mem_iUnion.mpr ⟨z,hx,hu⟩⟩
  have hc : 2 * (Q:ℝ) * (Q:ℝ)^20 ≤ (Q:ℝ)^30 := by
    calc
      _ ≤ (Q:ℝ) * (Q:ℝ) * (Q:ℝ)^20 := by gcongr; linarith
      _ = (Q:ℝ)^22 := by ring
      _ ≤ _ := pow_le_pow_right₀ (by linarith) (by decide)
  refine (measureReal_mono hcov).trans ((measureReal_iUnion_fintype_le _).trans ?_)
  refine le_trans ?_ (mul_le_mul_of_nonneg_right hc (measureReal_nonneg (μ := P) (s := V)))
  rw [mul_assoc]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (r.multiplicity j hV hbox)
    (by positivity : 0 ≤ 2 * (Q:ℝ)))
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => (measureReal_iUnion_fintype_le _).trans ?_
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum fun z _ => r.charge_one (C z) z.property (ht z) hQ hp hV hs i

end FPP3
