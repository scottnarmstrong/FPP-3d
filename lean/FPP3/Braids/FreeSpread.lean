module

public import FPP3.Braids.ControlPower
public import FPP3.Braids.ResidualAgreement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A finite mesh test for disagreement of free optimizers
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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


def freeSpread (ℓ : ℝ) (p : BraidSpace) (τ₀ δ : ℝ) : Set RationalField :=
  {X | ∃ w z, FreeNear X ℓ p τ₀ w ∧ FreeNear X ℓ p τ₀ z ∧
    ∃ l ∈ Icc (0:ℚ) 1, δ < dist (w l) (z l)}

theorem freeSpread_mesh (hX : RationalComposes X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : τ₀ ≤ 1) (hN : 0 < N)
    (hB : B = freeControl K R) (he : 2*B*√(1/N : ℝ)+κ ≤ δ)
    (hs : X ∈ freeSpread ℓ p τ₀ δ) :
    X ∈ ⋃ i : Fin (N+1), vectorSpread 0 1 (initialPrice ℓ p)
      (fun w => w (timeNet 0 1 N i)) B (B+1) τ₀ κ := by
  subst B
  obtain ⟨w,z,hw,hz,l,hl,hd⟩ := hs
  obtain ⟨_,hw₁,hw₂⟩ := hw.control hX h hK hℓ hp hτ
  obtain ⟨_,hz₁,hz₂⟩ := hz.control hX h hK hℓ hp hτ
  have hb := zero_le_one.trans (freeControl_bounds (zero_le_one.trans hK)
    ((norm_nonneg _).trans hp)).1
  by_contra hn
  refine hd.not_ge (holder_mesh_agreement zero_lt_one hN (by norm_num) hb he hw₂ hz₂ ?_ hl)
  intro i
  exact le_of_not_gt fun hi => hn (mem_iUnion.mpr
    ⟨i,w,z,hw.restrict hw₁ _,hz.restrict hz₁ _,hi⟩)

theorem freeSpread_bound (hν : InterpolatedLimit ν) (hK : 1 ≤ K)
    (hℓ : 1 ≤ ℓ) (hp : ‖p‖ ≤ R) (hτ : 0 < τ₀) (hτ' : τ₀ ≤ 1)
    (hN : 0 < N) (hB : B = freeControl K R) (hκ : 0 < κ) (hs : 16*τ₀ ≤ κ)
    (he : 2*B*√(1/N : ℝ)+(4*(1+(B+R))^3*κ+2*κ) ≤ δ) :
    (ν : Measure RationalField).real (freeSpread ℓ p τ₀ δ) ≤
      (ν : Measure RationalField).real {X | ¬ UnitEnvelope X K} +
        ((N:ℝ)+1)*((256*ℓ+128*(2*B+1))*τ₀/κ^2) := by
  have hb : 0 ≤ B := hB.symm ▸ zero_le_one.trans
    (freeControl_bounds (zero_le_one.trans hK) ((norm_nonneg _).trans hp)).1
  have ht (i : Fin (N+1)) := pricePosition_spread hν.perturbation hℓ hp hb hκ hτ hs
    (timeNet_mem zero_lt_one hN i)
  have hh := finite_failure_union (Subset.refl _) ht
  rw [Fintype.card_fin,Nat.cast_add,Nat.cast_one] at hh
  refine (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)).trans
    ((measureReal_union_le _ _).trans (add_le_add le_rfl hh))
  filter_upwards [hν.1.1] with X hX
  intro hx
  by_cases h : UnitEnvelope X K
  · exact Or.inr (freeSpread_mesh hX h hK hℓ hp hτ' hN hB he hx)
  exact Or.inl h

end FPP3
