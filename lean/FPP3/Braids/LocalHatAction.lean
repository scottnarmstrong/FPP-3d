module

public import FPP3.Braids.SlabObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transfer of a complete action from a confined part and the time exterior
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem slabCode_transfer (hh : slabCode a b S X = slabCode a b S Y)
    (hX : GlobalEnvelope X) (hab : a ≤ b) (hs : ∀ t ∈ Icc a b, w t ∈ S)
    (hw : ActionLe X w (Icc a b) a b D) : ActionLe Y w (Icc a b) a b D := by
  obtain ⟨n,hn⟩ := (action_regularTrack hX hab hw).window
  have he : (Icc a b).EqOn w ((Icc a b).indicator w) :=
    fun _ hi => (indicator_of_mem hi w).symm
  have ha := left_mem_Icc.mpr hab
  have hb := right_mem_Icc.mpr hab
  have hz : (Icc a b).indicator w ∈ pathWindow (Icc a b) S n n :=
    ⟨hn.1,fun t ht => he ht ▸ hs t ht,hn.2.2⟩
  have hw' := actionLe_eqOn (Subset.refl _) ha hb hw he
  exact actionLe_eqOn (Subset.refl _) ha hb ((slabCode_window hh hz D).mp hw') he.symm

def SameLocalHat (N j : ℕ) (S : Set BraidSpace) (X Y : RationalField) : Prop :=
  hatExterior N j X = hatExterior N j Y ∧
    slabCode (hatTime N (j-1)) (hatTime N (j+1)) S X =
      slabCode (hatTime N (j-1)) (hatTime N (j+1)) S Y

theorem SameLocalHat.symm (hh : SameLocalHat N j S X Y) : SameLocalHat N j S Y X :=
  ⟨hh.1.symm,hh.2.symm⟩

theorem action_restriction_eq (he : restrictRational a b X = restrictRational a b Y)
    (hw : ActionLe X w (Icc a b) a b D) : ActionLe Y w (Icc a b) a b D := by
  have hh (t : ℚ) (ht : t ∈ Icc a b) : (a:ℝ) ≤ t ∧ (t:ℝ) ≤ b :=
    ⟨by exact_mod_cast ht.1,by exact_mod_cast ht.2⟩
  rw [← action_restrict hh,he,action_restrict hh] at hw
  exact hw

theorem SameLocalHat.action (hh : SameLocalHat N j S X Y) (hX : GlobalEnvelope X)
    (hY : RationalComposes Y) (hN : 0 < N) (hj : j ≤ N)
    (hs : ∀ t ∈ Icc (hatTime N (j-1)) (hatTime N (j+1)), w t ∈ S)
    (hw : ActionLe X w (Icc 0 1) 0 1 D) : ActionLe Y w (Icc 0 1) 0 1 D := by
  have hl := hatTime_mem hN (j-1)
  have hr := hatTime_mem hN (j+1)
  have hm := (hatTime_cut hN hj).2.2.le
  obtain ⟨d,e,hd,he,hde⟩ := actionLe_split hl.1 hl.2 hw
  obtain ⟨f,g,hf,hg,hfg⟩ := actionLe_split hm hr.2 he
  have h₁ : restrictRational ((0:ℚ):ℝ) (hatTime N (j-1)) X =
      restrictRational ((0:ℚ):ℝ) (hatTime N (j-1)) Y := by
    rw [Rat.cast_zero]
    exact congrArg Prod.fst hh.1
  have h₂ : restrictRational (hatTime N (j+1)) ((1:ℚ):ℝ) X =
      restrictRational (hatTime N (j+1)) ((1:ℚ):ℝ) Y := by
    rw [Rat.cast_one]
    exact congrArg Prod.snd hh.1
  exact actionLe_join hY hl.1 hl.2 (action_restriction_eq h₁ hd)
    (actionLe_join hY hm hr.2 (slabCode_transfer hh.2 hX hm hs hf)
      (action_restriction_eq h₂ hg) hfg) hde

end FPP3
