module

public import FPP3.Braids.SiteSample
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Coarse parameters chosen independently of the fine exponent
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


def MarkFamily (ε ζ θ : ℝ) :=
  ∀ L : ℝ, ∀ᶠ K : ℝ in atTop, ∃ M c : ℝ, MarkLaw L ε ζ θ K M c

def PreparedMesh (ν : ProbabilityMeasure RationalField) (e : BraidSpace) (s t α γ : ℝ)
    (ε ζ θ a b δ δ₀ L K M c : ℝ) (n : ℕ) :=
  ∃ (S : Finset ℕ) (r₀ : ℕ → ℚ) (H₀ : ℕ → ℝ), RecordedRows ν S r₀ ∧
    PreparedRows ν n (meshSteepness α (dyadicSize n)) (meshEntrance ν (1/5) γ n)
      (meshPrice ν (1/5) (2*γ+1) n) e s t a b δ δ₀ ε ζ θ c L K M S r₀ H₀

def CoarsePreparation (ν : ProbabilityMeasure RationalField) (e : BraidSpace)
    (s t α γ a b δ₀ L : ℝ) :=
  0 < a ∧ a < b ∧ 0 < δ₀ ∧ 0 ≤ L ∧
  ∀ ε ζ θ K M c : ℝ, MarkLaw L ε ζ θ K M c →
    ∀ᶠ n in atTop, PreparedMesh ν e s t α γ ε ζ θ a b (1/200) δ₀ L K M c n

theorem ProfilePowers.coarse_preparation (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) (hb : 0 < b₀) (hb' : b₀ < 1) :
    ∃ a c L, CoarsePreparation ν e₀ s₀ t₀ α γ a b₀ c L := by
  obtain ⟨a,c,ha,ha',hc,hc'⟩ := coarse_records hν (by norm_num : (0:ℝ) < 1/5) (by norm_num) hb
  obtain ⟨L,hL,hf⟩ := h.prepare hν hα hγ he hs ht (by norm_num : (0:ℝ) < 1/200) hc
  refine ⟨a,c,L,ha,ha',hc,hL,?_⟩
  intro ε ζ θ K M c' hl
  filter_upwards [hc' a ha le_rfl,hf a b₀ ha hb' ε ζ θ c' K M hl] with n hn hm
  exact hm hn.select

theorem ProfilePowers.fine_preparation (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) (hf : MarkFamily ε ζ θ) (hη : η ∈ Ioc (0:ℝ) (1/4)) :
    ∃ d L K M c : ℝ, MarkLaw L ε ζ θ K M c ∧
      ∃ᶠ n in atTop,
        PreparedMesh ν e₀ s₀ t₀ α γ ε ζ θ (1-η) (1-η/2) (1/2) d L K M c n := by
  obtain ⟨hl,hu⟩ := hη
  have ha : 0 < 1-η := by linarith only [hu]
  have hb : 1-η/2 < 1 := by linarith only [hl]
  obtain ⟨d,hd,hh⟩ := fine_records hν (by norm_num : (0:ℝ) < 1/5) (by norm_num)
    ha.le (by linarith only [hl] : 1-η < 1-η/2) hb.le
  obtain ⟨L,_,he⟩ := h.prepare hν hα hγ he hs ht (half_pos zero_lt_one) hd
  obtain ⟨K,M,c,hc⟩ := (hf L).exists
  refine ⟨d,L,K,M,c,hc,?_⟩
  exact (hh.and_eventually (he _ _ ha hb ε ζ θ c K M hc)).mono fun _ hn =>
    hn.2 hn.1.select

end FPP3
