module

public import FPP3.Braids.IncomingClash
public import FPP3.Braids.StableScale
public import FPP3.Braids.LocalSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact control of a path approaching the site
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


theorem scale_past (hr : 0 < r) (ht : 12*r ≤ t) (ht' : t ≤ 1) :
    localTime r t 0 ≤ -2 ∧ 0 ≤ localTime r t 1 ∧
    LocalHorizon r (-2) 0 13 ∧ 0 ≤ worldTime r t (-2) := by
  refine ⟨(div_le_iff₀ hr).mpr (by linarith),div_nonneg (by linarith) hr.le,
    ⟨by norm_num,?_,by positivity,by norm_num,by norm_num⟩,?_⟩
  · rw [neg_le_neg_iff,le_div_iff₀ hr]
    linarith
  unfold worldTime
  linarith

theorem RegularScale.past (h : RegularScale ν X ℓ r t z L₀) (hr : 0 < r) :
    (r:ℝ) ≤ 1 ∧ t ∈ Icc (0:ℚ) 1 ∧
    localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100) ∧
    LocalCorrection (localField ν hr t z X) r L₀ ∧
    localTime r t 0 ≤ -2 ∧ 0 ≤ localTime r t 1 ∧ LocalHorizon r (-2) 0 13 ∧
    0 ≤ worldTime r t (-2) := by
  obtain ⟨_,hu,ht,ht',hv,hc⟩ := h
  exact ⟨hu,⟨by linarith,ht'⟩,hv,hc,scale_past hr ht ht'⟩

theorem SiteVisit.incoming (h : SiteVisit ν X ℓ p₁ r t z H τ w)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hr : 0 < r) (hc : RegularScale ν X ℓ r t z L₀) (hL : 0 ≤ L₀)
    (hH : 1 ≤ H) (hτ : τ ≤ 1) :
    LocalPathWindow (localField ν hr t z X) (-2) 0 L₀ 1 13 (visitBound L₀ H)
      (localTrack (localWidth ν r) r t z w) := by
  obtain ⟨hw,s,hs,hs',hh⟩ := h
  obtain ⟨hu,ht,hv,hc',ha,hb,hg,_⟩ := hc.past hr
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hu
  have hQ := localGauge_pos hν hp hu
  have hh' : |(localTime r t (worldTime r t s):ℝ)| ≤ 2 := by
    rw [localTime_world hr]
    exact abs_le.mpr ⟨by exact_mod_cast hs.1,by exact_mod_cast
      (show s ≤ 2 by linarith only [hs.2])⟩
  rw [localTrack,localPoint_norm hW,div_le_iff₀ hW] at hh
  exact hw.compact_window hx.1 hx.2 hℓ hν hr hu ht (hx.1.in_local hν hr hu t z).2.1 hc'
    hL zero_le_one (mul_le_mul_of_nonneg_right hτ hQ.le) hv hs' hH (by norm_num)
    hh' hh ha hb hg (by norm_num)

theorem localTrack_disjoint (hr : 0 < r) (hW : 0 < W) (z : BraidSpace)
    (ha : localTime r t 0 ≤ a) (hb : b ≤ 0)
    (hd : Disjoint (trackGraph 0 t w) (trackGraph 0 t w')) :
    Disjoint (trackGraph a b (localTrack W r t z w)) (trackGraph a b (localTrack W r t z w')) := by
  have hh : b ≤ localTime r t t := by simpa [localTime] using hb
  refine disjoint_left.mpr fun p hp hp' => ?_
  exact disjoint_left.mp hd (localTrack_graph hr hW t z 0 t w (trackGraph_mono ha hh _ hp))
    (localTrack_graph hr hW t z 0 t w' (trackGraph_mono ha hh _ hp'))

end FPP3
