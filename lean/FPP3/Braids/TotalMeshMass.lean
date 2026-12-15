module

public import FPP3.Braids.FineCharge
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The total occupied mass at the fine scales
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


theorem PreparedRows.charged
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1) (hb : b₀ ≤ 1) (hδ : δ ≤ 1)
    (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hE : ∀ o, MeasurableSet (E₀ o)) (hG : MeasurableSet G)
    (ha : ∀ X, X ∉ A₀ → ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X)
    (hA : (ν : Measure RationalField).real A₀ ≤ 4*(dyadicSize n)^16)
    (hp : (ν : Measure RationalField).real G ≤ (dyadicSize n)^γ)
    (hc : FineCharge ν n C L₀ M c η γ)
    (hf : ∀ o, ∀ X ∈ E₀ o, X ∉ A₀ → ∀ k ∈ S,
      ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o X →
      ∀ Y Z, ∀ hr : 0 < r₀ k, ControlledMove ν hr (H₀ k) ε ζ L₀
      (meshSiteTime o) (meshSitePoint o) X Y Z → Z ∈ G) :
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ E₀ ≤ massCeiling n d B *
      (fineFactor C L₀ M c * (n:ℝ) * (dyadicSize n)^(γ-((51:ℝ)/20)*η)) := by
  refine (h.joint_mass hν hg hC hη hb hδ h₁ h₂ hE hG ha hf).trans
    (mul_le_mul_of_nonneg_left ?_ (massCeiling_nonneg h.2.2.2.1 h.2.2.2.2.1 _))
  exact hc S (fun _ hj => (h.scales hb hj).2.2) _ _ measureReal_nonneg hA hp

noncomputable def totalMeshMass (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e : BraidSpace) (d B : ℝ) (P₁ P₂ : RationalField → RationalTrajectory) :=
  ∑ o : MeshSite ν (1/5) n, ∫ X, meshMass ν n ℓ p e d B P₁ P₂ o X ∂(ν : Measure RationalField)

theorem PreparedRows.total
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1) (hb : b₀ ≤ 1) (hδ : δ ≤ 1)
    (hs : s₀ ≤ ‖p₀‖) (ht : ‖p₀‖ ≤ t₀) (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hc : FineCharge ν n C L₀ M c η 0) :
    totalMeshMass ν n ℓ p₀ e₀ d B P₁ P₂ ≤ massCeiling n d B *
      (fineFactor C L₀ M c * (n:ℝ) * (dyadicSize n)^(-((51:ℝ)/20)*η)) := by
  let A := {X | ¬ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X}
  have hh : (ν : Measure RationalField).real A ≤ 4*(dyadicSize n)^16 := by
    refine (h.active hs ht h₁ h₂).trans ?_
    linarith only [show 0 ≤ (dyadicSize n)^16 by positivity]
  have hu := h.charged (A₀:=A) (E₀:=fun _ => univ) hν hg hC hη hb hδ h₁ h₂
    (fun _ => MeasurableSet.univ) MeasurableSet.univ (fun _ he => not_not.mp he) hh
    (by simp : (ν : Measure RationalField).real univ ≤ (dyadicSize n)^(0:ℝ)) hc
    (fun _ _ _ _ _ _ _ _ _ _ _ => mem_univ _)
  simpa only [occupiedMass,setIntegral_univ,zero_sub,neg_mul,totalMeshMass] using hu

end FPP3
