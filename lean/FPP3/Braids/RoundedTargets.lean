module

public import FPP3.Braids.BoxTuning
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing the desired offsets within a prescribed tolerance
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
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}
variable {ω' : Bool → ℝ} {ε' η' δ' : ℝ} {f₀ : Bool → ℚ}


theorem TunedPath.relax (h : TunedPath X E a b x₀ y₀ S₀ H δ η ε ω s t w C)
    (hd : δ ≤ δ') (he : η ≤ η') (hω : ∀ p, |ω p-ω' p| + ε ≤ ε') :
    TunedPath X E a b x₀ y₀ S₀ H δ' η' ε' ω' s t w C := by
  rcases h with hl|⟨l,m,D₁,D₂,D₃,hs,hm,ht,ha,hb,hx,hy,h₁,h₂,h₃,hf⟩
  · exact Or.inl hl
  refine Or.inr ⟨l,m,D₁,D₂,D₃,hs,hm,ht,ha,hb,hx,hy,h₁,h₂,h₃,fun hh => ?_⟩
  obtain ⟨hl,hu,p,hp,hq,hc⟩ := hf hh
  exact ⟨hl.trans hd,hu.trans hd,p,hp.trans he,hq.trans he,
    by linarith only [hc,hω p,neg_le_abs (ω p-ω' p)]⟩

theorem TunedBand.relax (h : TunedBand X Y E a b x₀ y₀ S₀ H δ η ε ω)
    (hd : δ ≤ δ') (he : η ≤ η') (hω : ∀ p, |ω p-ω' p| + ε ≤ ε') :
    TunedBand X Y E a b x₀ y₀ S₀ H δ' η' ε' ω' := by
  obtain ⟨hy,hl,hf,hc,hw⟩ := h
  refine ⟨hy,hl,hf,fun p => ?_,fun s t hst w C hC => (hw s t hst w C hC).relax hd he hω⟩
  linarith only [hc p,hω p,le_abs_self (ω p-ω' p)]

theorem BandForcing.relax
    (h : BandForcing ν a b E E' r P₀ Q M x₀ y₀ S₀ H δ η ε ω p₀ X)
    (hd : δ ≤ δ') (he : η ≤ η') (hω : ∀ p, |ω p-ω' p| + ε ≤ ε') :
    BandForcing ν a b E E' r P₀ Q M x₀ y₀ S₀ H δ' η' ε' ω' p₀ X :=
  fun C G hC hF hG => h C G hC hF
    (fun Y Z hy ht hf hg hZ => hG Y Z hy ht hf hg (hZ.relax hd he hω))

end FPP3
