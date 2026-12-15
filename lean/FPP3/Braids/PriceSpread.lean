module

public import FPP3.Braids.CutWinner
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-field near minimizers and their measurable spread test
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
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}


def LocalPrice (a b : ℚ) (G : RationalTrajectory → ℝ) : Prop :=
  ∀ ⦃w w'⦄, (Icc a b).EqOn w w' → G w = G w'

def NearPrice (X : RationalField) (a b : ℚ) (G : RationalTrajectory → ℝ)
    (B D τ₀ : ℝ) (w : RationalTrajectory) : Prop :=
  TracksIn a b B w ∧ ∃ c : ℝ, ActionLe X w (Icc a b) a b c ∧
  ∀ z : RationalTrajectory, TracksIn a b D z →
    ∀ c' : ℝ, ActionLe X z (Icc a b) a b c' → c+G w ≤ c'+G z+τ₀

def priceSpread (a b : ℚ) (G L₀ : RationalTrajectory → ℝ) (B D τ₀ κ : ℝ) :
    Set RationalField :=
  {X | ∃ w w', NearPrice X a b G B D τ₀ w ∧ NearPrice X a b G B D τ₀ w' ∧ L₀ w+κ < L₀ w'}

theorem nearPrice_cutTest (hX : RegularField X) (ha : a ≤ u) (hb : u ≤ b)
    (hG : LocalPrice a b G) (hY : LocalTrajectories (Icc a b) Y₀)
    (hw : TracksIn a b B w) (hy : w ∈ Y₀)
    (hc : ActionLe X w (Icc a b) a b H) (h : H + G w ≤ D) :
    cutPair a u b X ∈ cutTest a u b G B Y₀ D := by
  have he : (Icc a b).EqOn w ((Icc a b).indicator w) :=
    fun l hl => (indicator_of_mem hl w).symm
  have hab := ha.trans hb
  refine ⟨_,action_regularTrack hX.2.1 hab hc,?_,hY he hy,?_⟩
  · intro l hl
    rw [← he hl]
    exact hw l hl
  rw [cutPair_action hX.1 ha hb,← hG he]
  exact (actionLe_eqOn (Subset.refl _) (left_mem_Icc.mpr hab)
    (right_mem_Icc.mpr hab) hc he).raise (le_sub_iff_add_le.mpr h)

theorem priceSpread_transfer (hX : RegularField X) (ha : a ≤ u) (hb : u ≤ b)
    (hG : LocalPrice a b G) (hL : LocalPrice a b L₀) (hτ : 0 < τ₀)
    (h : X ∈ priceSpread a b G L₀ B D τ₀ κ) :
    cutPair a u b X ∈ cutSpread a u b G L₀ B D (2*τ₀) κ := by
  obtain ⟨w,z,⟨hw,c,hc,h₁⟩,⟨hz,d,hd,h₂⟩,hg⟩ := h
  let m := max (c+G w) (d+G z)
  obtain ⟨r,hr,hr'⟩ := exists_rat_btwn (show m-2*τ₀ < m-τ₀ by linarith)
  obtain ⟨s,hs,hs'⟩ := exists_rat_btwn (show L₀ w < L₀ z-κ by linarith)
  refine mem_iUnion.mpr ⟨r,mem_iUnion.mpr ⟨s,?_,?_,?_⟩⟩
  · rintro ⟨v,_,hv,_,hh⟩
    rw [cutPair_action hX.1 ha hb] at hh
    have hu : m ≤ (r:ℝ)+τ₀ := max_le
      (by linarith only [h₁ v hv _ hh]) (by linarith only [h₂ v hv _ hh])
    linarith
  · refine nearPrice_cutTest hX ha hb hG ?_ hw hs.le hc ?_
    · intro v v' hv h
      exact (hL hv).symm.trans_le h
    linarith only [hr,show c+G w ≤ m from le_max_left _ _]
  refine nearPrice_cutTest hX ha hb hG ?_ hz (by exact le_sub_iff_add_le.mp hs'.le) hd ?_
  · intro v v' hv h
    exact le_trans h (hL hv).le
  linarith only [hr,show d+G z ≤ m from le_max_right _ _]

end FPP3
