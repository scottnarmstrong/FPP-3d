module

public import FPP3.Braids.PastWindow
public import FPP3.Braids.WrongEntrance
public import FPP3.Braids.CutPrice
public import FPP3.Braids.UsableSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Confining near paths at a cut just before the site
-/

public section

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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}


theorem FreeNear.past_motion (hw : FreeNear X ℓ p₁ K w)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hc : RegularScale ν X ℓ r t z L₀) (hL : 0 ≤ L₀)
    (hd : dist (w t) z ≤ D) (hD : D ≤ localWidth ν r) (hK : K ≤ localGauge ν r)
    (hs : localTime r t s ∈ Icc (-2:ℚ) 0) (hg : |(localTime r t s:ℝ)| ≤ g₁)
    (hm : visitModulus L₀ 1*√g₁ ≤ V) :
    dist (w s) z ≤ V*localWidth ν r + D := by
  have hr := hc.choose
  obtain ⟨hu,ht,_⟩ := hc.past hr
  have hW := localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) hu
  have ht' : localTime r t t = 0 := by simp [localTime]
  have hw' : SiteVisit ν X ℓ p₁ r t z 1 1 w :=
    siteVisit_face (hw.mono (hK.trans_eq (one_mul _).symm)) hr hW ht
      (by rw [ht']; norm_num) ((hd.trans hD).trans_eq (one_mul _).symm)
  have he := (hw'.incoming hx hν hℓ hr hc hL le_rfl le_rfl).2.1 _
    hs (localTime r t t) (by rw [ht']; norm_num)
  rw [ht',Rat.cast_zero,sub_zero] at he
  refine (dist_triangle _ _ _).trans (add_le_add ?_ hd)
  rw [← localTrack_pair_dist hr hW t z w w s t,ht',mul_comm V]
  exact mul_le_mul_of_nonneg_left (he.trans
    ((mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hg) (visitModulus_nonneg _ _)).trans hm)) hW.le

theorem ThroughSite.past_cut (hh : ThroughSite X ℓ p₁ t z K D)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hc : RegularScale ν X ℓ r t z L₀) (hL : 0 ≤ L₀)
    (hD : D ≤ localWidth ν r) (hK : K ≤ localGauge ν r)
    (hs : localTime r t s ∈ Icc (-2:ℚ) 0) (hg : |(localTime r t s:ℝ)| ≤ g₁)
    (hm : visitModulus L₀ 1*√g₁ ≤ V) (hR : V*localWidth ν r+D ≤ R) :
    CutWindow X ℓ p₁ s (closedBall z R) K := by
  intro w hw
  exact mem_closedBall.mpr ((hw.past_motion hx hν hℓ hc hL (hh w hw) hD hK hs hg hm).trans hR)

end FPP3
