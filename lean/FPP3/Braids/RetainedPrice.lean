module

public import FPP3.Braids.TubeProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Paying for the tail after the last changed segment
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
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}


theorem stepSpan_fall (hr : 0 < r) (ha : c₀ ≤ t) (hd : c₁-c₀ ≤ 10*r) (s : ℚ) :
    stepSpan r t s ≤ 10 + stepSpan r c₁ s := by
  have hh := stepSpan_le hr (show c₁-t ≤ 10*r by linarith only [ha,hd])
  rw [← stepSpan_add r t c₁ s]
  exact add_le_add_left hh _

theorem RetainedSegment.prices (h : RetainedSegment Y X t (t+r) z (4*W) a s w C d' e' D)
    (hu : TubeUnits r W Q P₀ R J) (ho : BoxOutcome X Y t r z W Q R H B)
    (hs : AnchorStep φ c₀ c₁ r W t z)
    (hb : TubeInside φ J t b E) (hc : BandPrice X t b E r P₀ Q)
    (hf : FollowsTube φ J a s w) (hs' : s ≤ b) :
    ∃ C₁, TubeTravel X φ J a d' (w a) (w d') C₁ ∧
      TubeTravel Y φ J a e' (w a) (w e') (C₁+D) ∧
      C₁+D ≤ C + (11+stepSpan r c₁ s)*P₀*Q := by
  obtain ⟨⟨ht,hde,_,_,_,hw⟩,hd,he,C₁,C₂,h₁,h₂,hh⟩ := h
  obtain ⟨_,hq,hp,_⟩ := hu.range
  have hp' := zero_le_one.trans hp
  have ht' := ht.trans hde.le
  have hl := hb.cost hc hp' hq.le ht' he hs' (hf.sub (hd.trans hde.le) le_rfl) h₂
  have h₃ := stepSpan_fall hu.1 ((hs.order hu.1).1.le.trans ht') hs.1 s
  have h₄ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h₃ hp') hq.le
  refine ⟨C₁,⟨w,rfl,rfl,hf.sub le_rfl (hde.le.trans he),h₁⟩,
    ⟨w,rfl,rfl,hf.sub le_rfl he,?_⟩,?_⟩
  · exact actionLe_join ho.2.1.2.2.2.1.1 hd hde.le (ho.1.action h₁) hw le_rfl
  linarith only [hh,hl,h₄]

theorem TubeProjection.no_visit (h : TubeProjection X φ J a c₀ b r P₀ Q)
    (hu : TubeUnits r W Q P₀ R J) (ho : BoxOutcome X Y t r z W Q R H B)
    (hs : AnchorStep φ c₀ c₁ r W t z)
    (hb : TubeBridges X φ J c₀ c₁ t r z W P₀ Q) (hH : 100*P₀ ≤ H)
    (ha : a ≤ c₀) (hs' : s ∈ Icc c₁ b) (hw : TubeTravel X φ J a s (φ a) y C) :
    TubeTravel Y φ J a c₁ (φ a) (φ c₁) (C + (40+stepSpan r c₁ s)*P₀*Q) := by
  have hd := (hs.order hu.1).2.2.2
  have hl := (h s ⟨hd.le.trans hs'.1,hs'.2⟩ _ C hw).lower ho.1
  obtain ⟨_,hq,hp,_⟩ := hu.range
  have hp' := zero_le_one.trans hp
  have h₁ := stepSpan_fall hu.1 le_rfl hs.1 s
  have h₂ := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right h₁ hp') hq.le
  exact hl.join (ho.gain hu hs hb) ho.2.1.2.2.2.1.1 ha hd.le
    (by linarith only [h₂,mul_le_mul_of_nonneg_right hH hq.le,mul_nonneg hp' hq.le])

end FPP3
