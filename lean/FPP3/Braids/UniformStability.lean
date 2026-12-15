module

public import FPP3.Braids.PriceTranslation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability uniform over all rational positions and a compact range of lengths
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
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem translateTrack_meets (h : MeetsEvery (a-o) (b-o) ℓ
    (translateTrack o w) (translateTrack o w')) : MeetsEvery a b ℓ w w' := by
  intro l m hl hm ht hd
  have he : ℓ ≤ ((m-o:ℚ):ℝ)-((l-o:ℚ):ℝ) := by
    rwa [Rat.cast_sub,Rat.cast_sub,sub_sub_sub_cancel_right]
  refine h _ _ (sub_le_sub hl le_rfl) (sub_le_sub hm le_rfl) he (disjoint_left.mpr ?_)
  intro p hp hp'
  exact disjoint_left.mp hd (translateTrack_graph o _ _ _ hp) (translateTrack_graph o _ _ _ hp')

theorem PriceStable.of_translate (hab : a ≤ b)
    (h : PriceStable (translateRational o 0 X) (a-o) (b-o) G₀ B D H τ₀ δ ℓ) :
    PriceStable X a b G₀ B D H τ₀ δ ℓ := by
  intro w z hw hz hw' hz'
  obtain ⟨hl,hm⟩ := h _ _ (translateTrack_near o hab hw) (translateTrack_near o hab hz)
    (translateTrack_action o hab hw') (translateTrack_action o hab hz')
  refine ⟨?_,translateTrack_meets hm⟩
  intro l h
  have hh : l-o ∈ Icc (a-o) (b-o) :=
    ⟨sub_le_sub h.1 le_rfl,sub_le_sub h.2 le_rfl⟩
  simpa only [translateTrack,sub_add_cancel] using hl _ hh

theorem uniform_price_stability (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hs : 0 < s) (T : ℝ) (hB : 0 ≤ B) (hD : B < D) (H : ℝ)
    (hδ : 0 < δ) (hℓ : 0 < ℓ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ a b : ℚ, (b:ℝ)-a ∈ Icc s T → ∀ G₀ : BraidPair → ℝ, Continuous G₀ →
      (ν : Measure RationalField).real {X | ¬ PriceStable X a b G₀ B D H τ₀ δ ℓ} ≤ ε := by
  obtain ⟨m,hm⟩ := exists_nat_gt (max T 0)
  have hm' : (0:ℝ) < m := (le_max_right _ _).trans_lt hm
  obtain ⟨τ₀,hτ,hh⟩ := price_stability_at hρ hr 0 hs
    (by exact_mod_cast hm' : 0 < m) hB hD H hδ hℓ hε
  refine ⟨τ₀,hτ,?_⟩
  intro ν hν a b ht G₀ hg
  have hab : a < b := by exact_mod_cast (show (a:ℝ) < b from sub_pos.mp (hs.trans_le ht.1))
  have hl : s ≤ ((b-a:ℚ):ℝ)-(0:ℚ) := by simpa only [Rat.cast_zero,Rat.cast_sub,sub_zero] using ht.1
  have hu : b-a ≤ 0+(m:ℚ) := by
    rw [zero_add]
    exact_mod_cast ht.2.trans ((le_max_left _ _).trans hm.le)
  have he := (hν.scaled hr).2.1 a 0
  refine le_trans ?_ (hh ν hν (b-a) hl hu G₀ hg)
  refine ENNReal.toReal_mono (measure_ne_top _ _)
    ((measure_mono ?_).trans (he.measure_preimage_le _))
  intro X hx hu'
  apply hx
  refine PriceStable.of_translate (o := a) hab.le ?_
  rw [sub_self]
  exact hu'

end FPP3
