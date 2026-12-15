module

public import FPP3.Braids.GuideForcing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An affine price lower bound for a single run of visits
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}


noncomputable def guideSlot (j : ℕ) : ℝ := ((j/2:ℕ):ℝ)

noncomputable def slotPrice (B₁ : Bool → ℝ) (Q : ℝ) : ℝ := 4*B₁ true*Q

theorem guideSlot_mono (h : i₀ ≤ j₀) : guideSlot i₀ ≤ guideSlot j₀ := by
  unfold guideSlot
  exact_mod_cast Nat.div_le_div_right h

theorem guideSlot_range (hi : i₀ ≤ j₀) (hj : j₀ < 2*k) :
    0 ≤ guideSlot j₀+1-guideSlot i₀ ∧ guideSlot j₀+1-guideSlot i₀ ≤ k := by
  have hh : guideSlot j₀+1 ≤ k := by
    unfold guideSlot
    exact_mod_cast (show j₀/2+1 ≤ k by omega)
  have he : 0 ≤ guideSlot i₀ := Nat.cast_nonneg _
  constructor <;> linarith only [hh,he,guideSlot_mono hi]

theorem guideTarget_diff (B₁ : Bool → ℝ) (Q : ℝ) (k : ℕ) (ω : Bool → ℝ)
    (p : Bool) (i j : ℕ) :
    guideTarget B₁ Q k ω p (j/2+1) - guideTarget B₁ Q k ω p (i/2) =
      (-slotPrice B₁ Q + ω p / k) * (guideSlot j+1-guideSlot i) := by
  rw [guideTarget,guideTarget,guideSlot,guideSlot,slotPrice,Nat.cast_succ]
  ring

theorem guideTarget_lower (hi : i₀ ≤ j₀) (hj : j₀ < 2*k) (hω : |ω p₁| ≤ D) :
    -(slotPrice B₁ Q)*(guideSlot j₀+1-guideSlot i₀) - D ≤
      guideTarget B₁ Q k ω p₁ (j₀/2+1) - guideTarget B₁ Q k ω p₁ (i₀/2) := by
  have hk : (0:ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  have hD := (abs_nonneg _).trans hω
  obtain ⟨hl,hu⟩ := guideSlot_range hi hj
  rw [guideTarget_diff]
  have hv := mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right (abs_le.mp hω).1 hk.le) hl
  have he := mul_le_mul_of_nonpos_left hu (div_nonpos_of_nonpos_of_nonneg
    (neg_nonpos.mpr hD) hk.le)
  rw [div_mul_cancel₀ _ hk.ne'] at he
  linarith only [he,hv]

theorem guideTarget_full (hi : i₀ ≤ j₀) (hj : j₀ < 2*k)
    (hω : ω p₁ ≤ targetSaving B₁ Q k) :
    -targetSaving B₁ Q k + ω p₁ ≤
      guideTarget B₁ Q k ω p₁ (j₀/2+1) - guideTarget B₁ Q k ω p₁ (i₀/2) := by
  have hk : (0:ℝ) < k := by exact_mod_cast (show 0 < k by omega)
  have hh : -slotPrice B₁ Q + ω p₁ / k ≤ 0 := by
    have he : ω p₁ / k ≤ slotPrice B₁ Q := (div_le_iff₀ hk).mpr hω
    linarith only [he]
  rw [guideTarget_diff]
  refine le_trans ?_ (mul_le_mul_of_nonpos_left (guideSlot_range hi hj).2 hh)
  rw [add_mul,div_mul_cancel₀ _ hk.ne',targetSaving,slotPrice,neg_mul]

end FPP3
