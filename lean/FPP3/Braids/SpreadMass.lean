module

public import FPP3.Braids.SpreadCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A power saving in mass for bad global diameters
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
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}


theorem PreparedRows.diameter
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1/4) (hb : b₀ ≤ 1) (hδ : δ ≤ 1)
    (hs : s₀ ≤ ‖p₀‖) (ht : ‖p₀‖ ≤ t₀) (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hc : FineCharge ν n C L₀ M c η (1/25)) (hv : SpreadCharge ν n ℓ B t₀ M) :
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂
      (fun _ => spreadPair ℓ p₀ (30*B) (2*(dyadicSize n)^((1:ℝ)/100))) ≤
      massCeiling n d B *
      (fineFactor C L₀ M c * (n:ℝ) * (dyadicSize n)^((1:ℝ)/25-((51:ℝ)/20)*η)) := by
  obtain ⟨K',hK,hf,hB,hr,hp⟩ := hv
  let A := {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X} ∪
    {X | ¬UnitEnvelope X K'}
  have hh : (ν : Measure RationalField).real A ≤ 4*(dyadicSize n)^16 := by
    refine (measureReal_union_le _ _).trans ((add_le_add (h.active hs ht h₁ h₂) hf).trans ?_)
    linarith only [show 0 ≤ (dyadicSize n)^16 by positivity]
  have ha (X : RationalField) (he : X ∉ A) :
      ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X :=
    not_not.mp fun hn => he (.inl hn)
  refine h.charged hν hg hC (by linarith only [hη]) hb hδ h₁ h₂
    (fun _ => measurableSet_spreadPair _ _ _ _) (measurableSet_spreadPair _ _ _ _)
    ha hh (hp p₀ ht) hc ?_
  intro o X he hx j hj hr' Y Z hu hm
  have hi := (h.scales hb hj).2.1.trans
    (Real.rpow_le_rpow_of_exponent_ge (dyadicSize_pos n) (dyadicSize_le n)
      (by linarith only [hη] : (3:ℝ)/4 ≤ 1-η))
  have hk := hr _ (by exact_mod_cast hu) hi
  exact hr'.spread hν h.2.1 (ha X hx).1 h.2.2.1
    (not_not.mp fun hn => hx (.inr hn)) hK ht hB hk.1 hk.2 he hu hm

end FPP3
