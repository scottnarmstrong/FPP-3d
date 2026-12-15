module

public import FPP3.Braids.RetainedPrice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One-step projection and the reverse price inequality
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


theorem TubeProjection.advance (h : TubeProjection X φ J a c₀ b r P₀ Q)
    (hu : TubeUnits r W Q P₀ R J) (ho : BoxOutcome X Y t r z W Q R H B)
    (hs : AnchorStep φ c₀ c₁ r W t z)
    (hb : TubeBridges X φ J c₀ c₁ t r z W P₀ Q) (hH : 100*P₀ ≤ H)
    (hi : TubeInside φ J t b E) (hc : BandPrice X t b E r P₀ Q)
    (ha : a ≤ c₀) : TubeProjection Y φ J a c₁ b r P₀ Q := by
  rintro s hs' y C ⟨w,hw,hy,hf,he⟩
  have hh := hs.order hu.1
  have h₀ := (ha.trans hh.2.2.2.le).trans hs'.1
  rcases ho.2.1.symm.split h₀ he with ht|⟨d,e,D,ht⟩
  · exact h.no_visit hu ho hs hb hH ha hs' ⟨w,hw,hy,hf,ht⟩
  obtain ⟨C₁,_,hm,hp⟩ := ht.prices hu ho hs hi hc hf hs'.2
  rw [hw] at hm
  have h₁ := ht.1.1.trans ht.1.2.1.le
  have h₂ := ht.1.2.2.1
  have he' := ht.1.2.2.2.2.1
  have h₃ := ((hb e ⟨h₁,h₂⟩ _ he').2).lower ho.1
  have h₄ := mul_nonneg (zero_le_one.trans hu.range.2.2.1) hu.range.2.1.le
  exact hm.join h₃ ho.2.1.2.2.2.1.1 (ht.2.1.trans ht.1.2.1.le) (h₂.trans hh.2.2.1.le)
    (by linarith only [hp,h₄])

theorem TubeProjection.back (h : TubeProjection X φ J a c₀ b r P₀ Q)
    (hu : TubeUnits r W Q P₀ R J) (ho : BoxOutcome X Y t r z W Q R H B)
    (hs : AnchorStep φ c₀ c₁ r W t z) (hr : BoxRepair Y t r z W R) (hB : 0 ≤ B)
    (hi : TubeInside φ J t b E) (hc : BandPrice X t b E r P₀ Q)
    (ha : a ≤ c₀) (hb : c₁ ≤ b) (hw : TubeTravel Y φ J a c₁ (φ a) (φ c₁) C) :
    TubeTravel X φ J a c₀ (φ a) (φ c₀) (C + (B+61*P₀)*Q) := by
  obtain ⟨w,hx,hy,hf,he⟩ := hw
  obtain ⟨_,hq,hp,_⟩ := hu.range
  have hp' := zero_le_one.trans hp
  have hh := hs.order hu.1
  rcases ho.2.1.symm.split (ha.trans hh.2.2.2.le) he with ht|⟨d,e,D,ht⟩
  · refine (h.short hu.1 hp' hq.le ⟨hh.2.2.2.le,hb⟩ hs.1
      ⟨w,hx,hy,hf,ht⟩).raise ?_
    linarith only [mul_nonneg hp' hq.le,mul_nonneg hB hq.le]
  obtain ⟨C₁,hm,_,hl⟩ := ht.prices hu ho hs hi hc hf hb
  rw [hx] at hm
  simp only [stepSpan,sub_self,zero_div,add_zero] at hl
  have h₁ := hh.1.le.trans ht.1.1
  have h₂ := ht.1.2.1.le.trans (ht.1.2.2.1.trans hh.2.2.1.le)
  have h₃ := ho.restored_price hr ht.1
  refine (h.short hu.1 hp' hq.le ⟨h₁,h₂.trans hb⟩
    (by linarith only [h₂,hs.1]) hm).raise ?_
  linarith only [h₃,hl]

end FPP3
