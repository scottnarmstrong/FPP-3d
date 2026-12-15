module

public import FPP3.Braids.ZeroSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniqueness of the minimizing trajectory for a steep initial price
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


def FreeNear (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (τ₀ : ℝ)
    (w : RationalTrajectory) : Prop :=
  ∃ c : ℝ, ActionLe X w (Icc 0 1) 0 1 c ∧
  ∀ z : RationalTrajectory, ∀ d : ℝ, ActionLe X z (Icc 0 1) 0 1 d →
    c+initialPrice ℓ p w ≤ d+initialPrice ℓ p z+τ₀

theorem FreeNear.restrict (h : FreeNear X ℓ p τ₀ w) (hw : TracksIn 0 1 B w) (D : ℝ) :
    NearPrice X 0 1 (initialPrice ℓ p) B D τ₀ w := by
  obtain ⟨c,hc,he⟩ := h
  exact ⟨hw,c,hc,fun z _ => he z⟩

theorem FreeNear.bounded (h : FreeNear X ℓ p τ₀ w) (hg : GlobalEnvelope X) :
    ∃ B : ℝ, TracksIn 0 1 B w := by
  obtain ⟨c,hc,_⟩ := h
  obtain ⟨K,hK,hl⟩ := hg 0 1
  have ht : ((1:ℚ):ℝ)-((0:ℚ):ℝ) ≤ 1 := by norm_num
  exact ⟨_,fun _ hu => action_confinement hl hK zero_le_one ht hu le_rfl hc⟩

theorem position_unique (hν : PerturbationLaw ν) (hℓ : 1 ≤ ℓ)
    (p : BraidSpace) (hB : 0 ≤ B) (hu : u ∈ Icc (0:ℚ) 1) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ w w',
      NearPrice X 0 1 (initialPrice ℓ p) B (B+1) 0 w →
      NearPrice X 0 1 (initialPrice ℓ p) B (B+1) 0 w' → w u = w' u := by
  have he (q : ℚ) (hq : 0 < (q:ℝ)) := zero_position_spread hν hℓ
    (le_refl ‖p‖) hB hq hu
  filter_upwards [ae_all_iff.mpr (fun q => ae_all_iff.mpr (he q))] with X h
  intro w z hw hz
  by_contra hn
  have hd := dist_pos.mpr hn
  have hc : 0 < 4*(1+(B+‖p‖))^3+2 := by positivity
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn (div_pos hd hc)
  rw [lt_div_iff₀' hc] at hq'
  linarith only [h q hq w z hw hz,hq']

theorem free_unique (hν : PerturbationLaw ν) (hℓ : 1 ≤ ℓ) (p : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ w w',
      FreeNear X ℓ p 0 w → FreeNear X ℓ p 0 w' → (Icc (0:ℚ) 1).EqOn w w' := by
  have hh (n : ℕ) (u : ℚ) (hu : u ∈ Icc (0:ℚ) 1) :=
    position_unique hν hℓ p (Nat.cast_nonneg n) hu
  filter_upwards [hν.1,ae_all_iff.mpr (fun n => ae_all_iff.mpr
    (fun u => ae_all_iff.mpr (hh n u)))] with X hX he
  intro w z hw hz u hu
  obtain ⟨B,hB⟩ := hw.bounded hX.2.1
  obtain ⟨D,hD⟩ := hz.bounded hX.2.1
  obtain ⟨n,hn⟩ := exists_nat_ge (max B D)
  exact he n u hu w z (hw.restrict (fun i hi =>
    (hB i hi).trans ((le_max_left _ _).trans hn)) _) (hz.restrict (fun i hi =>
      (hD i hi).trans ((le_max_right _ _).trans hn)) _)

end FPP3
