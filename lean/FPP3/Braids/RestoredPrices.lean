module

public import FPP3.Braids.IncomingRestore
public import FPP3.Braids.ProfileCompetitors
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prefix and suffix price comparisons for a short possible overlap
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


theorem overlap_full (hr : 0 < r) (hb : b ≤ a+r) (s t : ℚ) :
    OverlapAtMost r a b s t 1 := by
  intro l m hl _ _ hm _
  exact (div_le_one (by exact_mod_cast hr : (0:ℝ)<r)).mpr
    (by exact_mod_cast (show m-l ≤ r by linarith))

theorem overlap_prefix (hr : 0 < r) (he : (t:ℝ)-a ≤ δ*(r:ℝ)) (b s : ℚ) :
    OverlapAtMost r a b s t δ := by
  intro l m hl _ _ _ hm
  refine (div_le_iff₀ (by exact_mod_cast hr : (0:ℝ)<r)).mpr (le_trans ?_ he)
  exact sub_le_sub (by exact_mod_cast hm) (by exact_mod_cast hl)

theorem overlap_suffix (hr : 0 < r) (he : (b:ℝ)-s ≤ δ*(r:ℝ)) (a t : ℚ) :
    OverlapAtMost r a b s t δ := by
  intro l m _ hl _ hm _
  refine (div_le_iff₀ (by exact_mod_cast hr : (0:ℝ)<r)).mpr (le_trans ?_ he)
  exact sub_le_sub (by exact_mod_cast hm) (by exact_mod_cast hl)

theorem BandRestore.ordinary (h : BandRestore Y X a b r C Q)
    (hr : 0 < r) (hb : b ≤ a+r) :
    PassageTransfer Y X a b univ (C*Q) := by
  intro s t hst w D hw
  simpa only [Real.one_rpow,mul_one] using h s t 1 hst zero_le_one
    (overlap_full hr hb s t) w D hw

theorem BandRestore.prefix (h : BandRestore Y X a b r C Q)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ) (p : BraidSpace) (ht : 0 ≤ t)
    (ho : OverlapAtMost r a b 0 t δ) (hδ : 0 ≤ δ)
    (hw : ActionLe Y w (Icc 0 t) 0 t D) :
    arrivalPrice X ℓ p t (w t) ≤ D+initialPrice ℓ p w+C*δ^((1:ℝ)/10)*Q := by
  obtain ⟨w',hh,h'⟩ := h _ _ _ ht hδ ho _ _ hw
  have he := arrivalPrice_competitor hx.1.2.1 (zero_le_one.trans hℓ) p ht h'
  rw [hh.2.1,initialPrice,hh.1] at he
  rw [initialPrice]
  linarith only [he]

theorem BandRestore.suffix (h : BandRestore Y X a b r C Q)
    (hx : TypicalField X) (hs : s ≤ 1) (ho : OverlapAtMost r a b s 1 δ)
    (hδ : 0 ≤ δ) (hw : ActionLe Y w (Icc s 1) s 1 D) :
    departurePrice X s (w s) ≤ D+C*δ^((1:ℝ)/10)*Q := by
  obtain ⟨w',hh,h'⟩ := h _ _ _ hs hδ ho _ _ hw
  have he := departurePrice_competitor hx.1.2.1 hs h'
  rwa [hh.1] at he

end FPP3
