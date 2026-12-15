module

public import FPP3.Braids.SiteSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability tests chosen successively and before the fine scales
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


def SiteScales (ν : ProbabilityMeasure RationalField) (e : BraidSpace)
    (s t α γ a b δ₀ L : ℝ) :=
  0 < a ∧ a < b ∧ 0 < δ₀ ∧ 0 ≤ L ∧
  ∀ H : ℝ, 1 ≤ H → ∀ δ₁ : ℝ, 0 < δ₁ → ∃ τ₁ ∈ Ioc (0:ℝ) 1,
  ∀ δ₂ : ℝ, 0 < δ₂ → ∃ τ₂ ∈ Ioc (0:ℝ) 1,
    SiteSeries ν e s t α γ a b δ₀ L H τ₁ τ₂ δ₁ δ₂

theorem CoarsePreparation.scales (h : CoarsePreparation ν e₀ s₀ t₀ α γ a₀ b₀ δ₀ L₀)
    (hp : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀)
    (hb : b₀ ≤ 1/2) :
    SiteScales ν e₀ s₀ t₀ α γ a₀ b₀ δ₀ L₀ := by
  obtain ⟨ε,ζ,θ,_,hf⟩ := uniform_marks
  refine ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,?_⟩
  intro H hH δ₁ hd
  let R := visitBound L₀ H+1
  let K := visitAction L₀ H+3
  have hR : 0 < R := by unfold R; linarith only [visitBound_one L₀ hH]
  obtain ⟨M₄,hD,M,c,hl⟩ := ((eventually_ge_atTop R).and (hf L₀)).exists
  have hh : 3*R < M₄^3 := (mul_le_mul_of_nonneg_left hD (by norm_num : (0:ℝ) ≤ 3)).trans_lt
    (cube_gap (by linarith only [hl.1]))
  obtain ⟨ξ,hξ,hξ'⟩ := chain_threshold (markingRadius L₀ M) hl.2.2.1 (1/200*δ₀)
  obtain ⟨τ₁,h₁⟩ := coarse_tolerance hR K hd hξ
  refine ⟨min 1 τ₁,⟨lt_min zero_lt_one h₁.1,min_le_left _ _⟩,?_⟩
  intro δ₂ hd'
  obtain ⟨τ₂,h₂⟩ := coarse_tolerance hR K hd' hξ
  refine ⟨min 1 τ₂,⟨lt_min zero_lt_one h₂.1,min_le_left _ _⟩,?_⟩
  obtain ⟨P,hP,hsp⟩ := alarm_spacing hν (by linarith only [hl.1,hl.2.1] : 1 ≤ M)
    L₀ (visitModulus L₀ H) h₁ h₂
  exact h.series hp hν hα hγ he hs ht hb hf hl hH hh hξ.le hξ' h₁ h₂ hP hsp

theorem ProfilePowers.site_scales (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) :
    ∃ a c L, SiteScales ν e₀ s₀ t₀ α γ a (1/200) c L := by
  obtain ⟨a,c,L,hp⟩ := h.coarse_preparation hν hα hγ he hs ht
    (by norm_num : (0:ℝ) < 1/200) (by norm_num)
  exact ⟨a,c,L,hp.scales h hν hα hγ he hs ht (by norm_num)⟩

end FPP3
