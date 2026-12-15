module

public import FPP3.Braids.LastChord
public import FPP3.Braids.PairedOffer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting a competitor from the marked site to every endpoint of the cut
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


theorem FreeNear.window_offer (h : FreeNear X ℓ p₁ K w)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (hb : 0 ≤ b) (hbt : b < t) (ht : t ≤ 1) :
    WindowOffer X ℓ p₁ b t (w b) (w t) K := by
  have hh := (freeNear_iff_action hx.1.1 hx.2 hℓ).mp h
  obtain ⟨_,_,h₁,h₂,h₃⟩ := actionLe_split hb (hbt.le.trans ht) hh
  obtain ⟨_,_,h₄,h₅,h₆⟩ := actionLe_split hbt.le ht h₂
  have h₇ := arrivalPrice_competitor hx.1.2.1 (zero_le_one.trans hℓ) p₁ hb h₁
  have h₈ := departurePrice_competitor hx.1.2.1 ht h₅
  have h₉ := actionLe_link h₄ (left_mem_Icc.mpr hbt.le) (right_mem_Icc.mpr hbt.le) hbt
  rw [WindowOffer,FPP3.arrivalGap,rationalCost_apply _ hbt]
  linarith only [h₃,h₆,h₇,h₈,h₉]

theorem WindowOffer.perturb (h : WindowOffer X ℓ p₁ b t y x K)
    (hr : 0 < r) (hW : 0 < localWidth ν r)
    (h₁ : PriceContinuity ν X ℓ r t z R δ ε) (h₂ : LastChord ν X r t z R δ' ε)
    (hb : localTime r t b ∈ Icc (-2:ℚ) (-3/4)) (hs : localTime r t s ∈ Icc (-1/5:ℚ) 0)
    (ht : |(localTime r t s:ℝ)| ≤ g₁)
    (hx : dist x z ≤ J*localWidth ν r) (hp : dist p₂ z ≤ J*localWidth ν r)
    (hy : dist y z ≤ R*localWidth ν r) (hJ : J ≤ R)
    (hv : g₁ ≤ δ) (hv' : g₁ ≤ δ') (hu : 2*J ≤ δ) (hu' : 2*J ≤ δ')
    (hK : K+2*(ε*localGauge ν r) ≤ V) :
    WindowOffer X ℓ p₁ b s y p₂ V := by
  have ht' : localTime r t t = 0 := by simp [localTime]
  have hs' : localTime r t s ∈ Icc (-2:ℚ) 0 := Icc_subset_Icc (by norm_num) le_rfl hs
  have he : arcDuration s t ≤ δ*(r:ℝ) := by
    rw [← div_le_iff₀ (by exact_mod_cast hr : (0:ℝ) < r),← localTime_duration hr t,ht',
      arcDuration,Rat.cast_zero,zero_sub,abs_neg]
    exact ht.trans hv
  have hm := mul_le_mul_of_nonneg_right hJ hW.le
  have hh : dist p₂ x ≤ (2*J)*localWidth ν r := by
    rw [dist_comm] at hx
    linarith only [hp,hx,dist_triangle p₂ z x]
  have ha := (h₁ s t hs' (by rw [ht']; norm_num) p₂ x (hp.trans hm) (hx.trans hm) he
    (hh.trans (mul_le_mul_of_nonneg_right hu hW.le))).1
  have hd := h₂ b s hb hs p₂ x y (hp.trans hm) (hx.trans hm) hy (ht.trans hv')
    (hh.trans (mul_le_mul_of_nonneg_right hu' hW.le))
  unfold WindowOffer at h ⊢
  linarith only [h,hK,(abs_le.mp ha).2,(abs_le.mp hd).2]

end FPP3
