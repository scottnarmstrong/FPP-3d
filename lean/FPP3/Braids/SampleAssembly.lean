module

public import FPP3.Braids.SampleCosts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Combining coarse and fine rows at the same mesh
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
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}
variable {χ β₀ : ℝ}


theorem SampleCosts.sample
    (h : SampleCosts ν e₀ s₀ t₀ α γ b₀ δ₀ C L₀ M c L₁ M₃ c₁ η Pₐ n)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ∈ Ioc (0:ℝ) (1/4)) (hb : b₀ ≤ 1) (hδ : 0 < δ₀)
    (hH : 1 ≤ H) (hD : 3*(visitBound L₀ H+1) < M₄^3)
    (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(1/200*δ₀)))
    (ht₁ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₁ δ₁ ξ)
    (ht₂ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₂ δ₂ ξ)
    (hP : 0 < Pₐ) (hsp : AlarmSpacing ν L₀ M (visitModulus L₀ H) τ₁ τ₂ δ₁ δ₂ Pₐ)
    (hc : PreparedMesh ν e₀ s₀ t₀ α γ ε ζ θ a₀ b₀ (1/200) δ₀ L₀ M₄ M c n)
    (hf : PreparedMesh ν e₀ s₀ t₀ α γ ε ζ θ (1-η) (1-η/2) (1/2) δ₄ L₁ M₀ M₃ c₁ n) :
    SiteSample ν n (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
      (meshPrice ν (1/5) (2*γ+1) n) e₀ s₀ t₀ a₀ b₀ δ₀ L₀ H (min 1 τ₁) (min 1 τ₂)
      δ₁ δ₂ η (stabilityGain Pₐ) (sampleFactor C L₀ M c L₁ M₃ c₁) := by
  obtain ⟨S,r₀,H₀,hr,hc⟩ := hc
  obtain ⟨S',r₁,H₁,_,hf⟩ := hf
  obtain ⟨hs,hch,hf₁,hv,hu,hf₂,hh⟩ := h
  exact hc.sample hf hν hg hC hη.2 hb (by linarith only [hη.1]) hP hs hch (by positivity)
    hξ hξ' (by norm_num) (by norm_num) le_rfl hH hsp hr hD ht₁ ht₂ hf₁ hv hu hf₂ hh

end FPP3
