module

public import FPP3.Braids.PriceContinuity
public import FPP3.Braids.LocalModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform continuity of the last chord from the outgoing face to the cut
-/

@[expose] public section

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


def LastChord (ν : ProbabilityMeasure RationalField) (X : RationalField)
    (r t : ℚ) (z : BraidSpace) (R δ ε : ℝ) : Prop :=
  ∀ b s : ℚ, localTime r t b ∈ Icc (-2:ℚ) (-3/4) →
    localTime r t s ∈ Icc (-1/5:ℚ) 0 →
    ∀ x y p : BraidSpace, dist x z ≤ R*localWidth ν r → dist y z ≤ R*localWidth ν r →
      dist p z ≤ R*localWidth ν r → |(localTime r t s:ℝ)| ≤ δ → dist x y ≤ δ*localWidth ν r →
      |rationalCost X b s p x - rationalCost X b t p y| ≤ ε*localGauge ν r

theorem uniform_last_chord (hL : 0 ≤ L₀) (hR : 1 ≤ R) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (ν : ProbabilityMeasure RationalField), MomentLimit ν →
      ∀ (X : RationalField) (ℓ : ℝ) (r t : ℚ) (z : BraidSpace), RegularField X →
      RegularScale ν X ℓ r t z L₀ → LastChord ν X r t z R δ ε := by
  obtain ⟨δ,hδ,hd⟩ := local_chord_modulus hL (by norm_num : (1:ℝ) ≤ 13) hR
    (by norm_num : (0:ℝ) < 1/2) hε
  refine ⟨δ,hδ,?_⟩
  intro ν hν X ℓ r t z hx h b s hb hs x y p hx' hy' hp' hs' hv'
  have hr := h.choose
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨hr',_,_,hc,_,_,hu,_⟩ := h.past hr
  have hX := (hx.in_local hν hr hr' t z).1
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have h₁ : (localTime r t b:ℝ) ≤ -3/4 := by exact_mod_cast hb.2
  have h₂ : (-1:ℝ)/5 ≤ localTime r t s := by exact_mod_cast hs.1
  have hm := hd _ _ _ _ hX hu hc _ 0 _ _ hb.1 le_rfl (by rw [Rat.cast_zero]; linarith only [h₁])
    hb.1 hs.2 (by linarith only [h₁,h₂])
    (localPoint (localWidth ν r) z p) (localPoint (localWidth ν r) z y)
    (localPoint (localWidth ν r) z p) (localPoint (localWidth ν r) z x)
    (by rwa [localPoint_norm hW,div_le_iff₀ hW]) (by rwa [localPoint_norm hW,div_le_iff₀ hW])
    (by rwa [localPoint_norm hW,div_le_iff₀ hW]) (by rwa [localPoint_norm hW,div_le_iff₀ hW])
    (by simpa using hδ.le) (by rwa [Rat.cast_zero,zero_sub,abs_neg])
    (by simpa using hδ.le) ((dist_comm _ _).trans_le (localPoint_dist_le hW hv' z))
  have ht : worldTime r t 0 = t := by simp [worldTime]
  simp only [localField_cost,worldTime_local hr,ht,worldPoint_local hW,
    ← sub_div,abs_div,abs_of_pos hQ] at hm
  exact (div_le_iff₀ hQ).mp hm

end FPP3
