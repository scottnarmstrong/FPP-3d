module

public import FPP3.Braids.SampleAssembly
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Positive gain independent of the width of the fine scale range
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


def SiteSeries (ν : ProbabilityMeasure RationalField) (e : BraidSpace)
    (s t α γ a b δ₀ L H τ₁ τ₂ δ₁ δ₂ : ℝ) :=
  ∃ β : ℝ, 0 < β ∧ ∀ η ∈ Ioc (0:ℝ) (1/4), ∃ C : ℝ, 0 < C ∧
    ∃ᶠ n in atTop, SiteSample ν n (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
      (meshPrice ν (1/5) (2*γ+1) n) e s t a b δ₀ L H τ₁ τ₂ δ₁ δ₂ η β C

theorem CoarsePreparation.series (h : CoarsePreparation ν e₀ s₀ t₀ α γ a₀ b₀ δ₀ L₀)
    (hp : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀)
    (hb : b₀ ≤ 1/2) (hf : MarkFamily ε ζ θ) (hl : MarkLaw L₀ ε ζ θ M₄ M c)
    (hH : 1 ≤ H) (hD : 3*(visitBound L₀ H+1) < M₄^3)
    (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(1/200*δ₀)))
    (ht₁ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₁ δ₁ ξ)
    (ht₂ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₂ δ₂ ξ)
    (hP : 0 < Pₐ) (hsp : AlarmSpacing ν L₀ M (visitModulus L₀ H) τ₁ τ₂ δ₁ δ₂ Pₐ) :
    SiteSeries ν e₀ s₀ t₀ α γ a₀ b₀ δ₀ L₀ H (min 1 τ₁) (min 1 τ₂) δ₁ δ₂ := by
  obtain ⟨C,hC,hg⟩ := gauge_ratio_power (by norm_num : (0:ℝ) < 1/5) (by norm_num)
    (by norm_num : (1:ℝ)/2 < 11/20)
  obtain ⟨_,_,hδ,_,hc⟩ := h
  refine ⟨_,stabilityGain_pos hP,?_⟩
  intro η hη
  obtain ⟨δ₄,L₁,M₀,M₃,c₁,hl',hh⟩ := hp.fine_preparation hν hα hγ he hs ht hf hη
  refine ⟨_,sampleFactor_pos hC hl'.2.2.1 L₀ M c L₁ M₃,?_⟩
  have hM : 1 ≤ M₃ := by linarith only [hl'.1,hl'.2.1]
  have hu := hp.costs hν hα hγ he hs ht hC hδ hP hη.1.le
    (by linarith only [hb,hη.2] : b₀ < 1-η) hl.2.2.1 hl'.2.2.1 hM L₀ M L₁
  refine (hh.and_eventually (hu.and (hc _ _ _ _ _ _ hl))).mono ?_
  intro n hn
  exact hn.2.1.sample hν (hg ν hν) hC hη (by linarith only [hb]) hδ hH hD hξ hξ' ht₁ ht₂
    hP hsp hn.2.2 hn.1

end FPP3
