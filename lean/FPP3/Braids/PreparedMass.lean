module

public import FPP3.Braids.MarkPreparation
public import FPP3.Braids.FineMarkCost
public import FPP3.Braids.ChainPowers
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Charging arbitrary exceptional sites to a final-field event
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


noncomputable def occupiedMass (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ : ℝ)
    (p e : BraidSpace) (d B : ℝ) (P₁ P₂ : RationalField → RationalTrajectory)
    (E : MeshSite ν (1/5) n → Set RationalField) :=
  ∑ o : MeshSite ν (1/5) n, ∫ X in E o,
    meshMass ν n ℓ p e d B P₁ P₂ o X ∂(ν : Measure RationalField)

theorem PreparedRows.joint_mass
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₀ δ δ₀ ε ζ θ c L₀ K M S r₀ H₀)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1) (hb : b₀ ≤ 1) (hδ : δ ≤ 1)
    (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hE : ∀ o, MeasurableSet (E₀ o)) (hG : MeasurableSet G)
    (ha : ∀ X, X ∉ A₀ → ActiveRows ν n S r₀ H₀ ε ζ θ c L₀ M ℓ δ p₀ e₀ d B P₁ P₂ X)
    (hf : ∀ o, ∀ X ∈ E₀ o, X ∉ A₀ → ∀ k ∈ S,
      ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o X →
      ∀ Y Z, ∀ hr : 0 < r₀ k, ControlledMove ν hr (H₀ k) ε ζ L₀
      (meshSiteTime o) (meshSitePoint o) X Y Z → Z ∈ G) :
    occupiedMass ν n ℓ p₀ e₀ d B P₁ P₂ E₀ ≤
    massCeiling n d B * ((Fintype.card (MeshSite ν (1/5) n):ℝ) *
      (ν : Measure RationalField).real A₀ + (S.card:ℝ)*(fineBill C η n*
        (markingCost (markingRadius L₀ M)/c * (ν : Measure RationalField).real G))) := by
  have hh := h.markRows hν
  have hs := fun {k} (hk : k ∈ S) => h.scales hb hk
  obtain ⟨hl,hL,hℓ,hd,hB,_⟩ := h
  refine fine_joint_cost (H₀:=H₀) (W₀:=fun j => localWidth ν (r₀ j))
    (K₁:=closeSlack ν θ r₀ H₀) hν hg hC hη
    (fun j hj => (hh j hj).1) (fun _ hj => (hs hj).1) (fun _ hj => (hs hj).2.1)
    h₁.1 h₂.1 hd hB hℓ (fun j hj => (hh j hj).2.2.2.2) hl.radius hl.2.2.1
    (fun j hj => (hh j hj).2.2.1) hE hG ?_
  intro o X he hw
  refine or_iff_not_imp_left.mpr fun hn => ?_
  obtain ⟨hx,hu,hv⟩ := ha X hn
  obtain ⟨k,hk,hk',_⟩ := (hv o hw).choose hδ
  exact ⟨k,hk,hu.force hν hx hL hℓ hk hk' hG (hf o X he hn k hk hk')⟩

end FPP3
