module

public import FPP3.Braids.FourSlabLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Action comparison across the coupled fields
-/

public section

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
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


theorem action_same_slab (hab : a ≤ b)
    (hh : restrictRational a b X = restrictRational a b Y)
    (he : a < b → (Icc a b).EqOn w w') (hw : ActionLe X w (Icc a b) a b D) :
    ActionLe Y w' (Icc a b) a b D := by
  rcases hab.eq_or_lt with rfl|h
  · intro L hL
    rw [partition_self hL,partitionCost]
    exact hw [] ⟨left_mem_Icc.mpr le_rfl,rfl⟩
  rw [← exact_restriction X] at hw
  rw [← exact_restriction Y,← hh]
  exact actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab) hw (he h)

theorem FourSlabRelation.middle (hY : RationalComposes Y) (hu : a ≤ u) (hub : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hh : FourSlabRelation a u b (-(θ • p₁)) (-(θ • q₁)) (-(θ • p₂)) (-(θ • q₂)) X Y)
    (hw : ActionLe X w (Icc a b) a b D) :
    ActionLe Y (w+θ • w₀) (Icc a b) a b (D + cutVariation a u b q₁ q₂ w θ) := by
  have he : cutPair a u b Y = velocityShift a u b p₁ q₁ p₂ q₂ θ (X,X) :=
    Prod.ext hh.2.1.symm hh.2.2.1.symm
  rw [← cutPair_action hY hu hub,he,cutAction_shift hu hub h₁ h₂,add_sub_cancel_right]
  exact actionLe_split hu hub hw

theorem FourSlabRelation.action (hY : RationalComposes Y)
    (ha : 0 ≤ a) (hu : a ≤ u) (hub : u ≤ b) (hb : b ≤ 1)
    (hl : 0 < a → ∀ i ∈ Icc 0 a, w₀ i = 0)
    (hr : b < 1 → ∀ i ∈ Icc b 1, w₀ i = 0)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hh : FourSlabRelation a u b (-(θ • p₁)) (-(θ • q₁)) (-(θ • p₂)) (-(θ • q₂)) X Y)
    (hw : ActionLe X w (Icc 0 1) 0 1 D) :
    ActionLe Y (w+θ • w₀) (Icc 0 1) 0 1 (D + cutVariation a u b q₁ q₂ w θ) := by
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split ha ((hu.trans hub).trans hb) hw
  obtain ⟨c,f,hc,hf,hcf⟩ := actionLe_split (hu.trans hub) hb he
  have h₀ : ActionLe Y (w+θ • w₀) (Icc 0 a) 0 a d := by
    refine action_same_slab ha (by rw [Rat.cast_zero];exact hh.1) ?_ hd
    intro ht i hi
    simp only [Pi.add_apply,Pi.smul_apply,hl ht i hi,smul_zero,add_zero]
  have h₃ : ActionLe Y (w+θ • w₀) (Icc b 1) b 1 f := by
    refine action_same_slab hb (by rw [Rat.cast_one];exact hh.2.2.2) ?_ hf
    intro ht i hi
    simp only [Pi.add_apply,Pi.smul_apply,hr ht i hi,smul_zero,add_zero]
  have hₘ := hh.middle hY hu hub h₁ h₂ hc
  exact actionLe_join hY ha ((hu.trans hub).trans hb) h₀
    (actionLe_join hY (hu.trans hub) hb hₘ h₃ le_rfl) (by linarith only [hde,hcf])

end FPP3
