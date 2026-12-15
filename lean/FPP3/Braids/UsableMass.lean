module

public import FPP3.Braids.UsableSite
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The coarse power gain before any choice of exchange bands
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


noncomputable def stabilityGain (P : ℕ) := min ((1:ℝ)/(2*P)) (1/25)

theorem stabilityGain_pos (hP : 0 < Pₐ) : 0 < stabilityGain Pₐ :=
  lt_min (by positivity) (by norm_num)

noncomputable def stabilityFactor (C L M c L₁ M₃ c₁ : ℝ) :=
  chainFactor C (markingCost (markingRadius L₁ M₃)/c₁) (markingCost (markingRadius L M)/c) +
    fineFactor C L₁ M₃ c₁ + 1

theorem stabilityFactor_pos (hC : 1 ≤ C) (hc : 0 < c) (hc₁ : 0 < c₁) (L M L₁ M₃ : ℝ) :
    0 < stabilityFactor C L M c L₁ M₃ c₁ :=
  add_pos (add_pos (chainFactor_pos hC (div_pos (markingCost_pos _) hc₁).le
    (div_pos (markingCost_pos _) hc).le) (fineFactor_pos hC hc₁ _ _)) zero_lt_one

theorem PreparedRows.usable
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1/4) (hb : b₀ ≤ 1) (hb' : b₁' ≤ 1) (hP : 0 < Pₐ)
    (hs : TerminalSpacing ν n η b₀ M₃)
    (hc : CoarseCharge ν n Pₐ (δ*δ₀) C (markingCost (markingRadius L₁ M₃)/c₁)
      (markingCost (markingRadius L₀ M)/c) η)
    (hα : 0 < δ*δ₀) (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(δ*δ₀)))
    (hδ : 0 ≤ δ) (hδ' : δ₃ ≤ 1) (hR : 1 ≤ R) (hΛ : 0 ≤ Λ)
    (hsp : AlarmSpacing ν L₀ M Λ τ₁ τ₂ δ₁ δ₂ Pₐ)
    (hr : RecordedRows ν S r₀) (hD : 3*R < M₄^3)
    (ht₁ : CoarseTolerance R (K+3) τ₁ δ₁ ξ) (ht₂ : CoarseTolerance R (K+3) τ₂ δ₂ ξ)
    (h₁ : Optimum ν ℓ 0 P₁) (h₂ : Optimum ν ℓ p₀ P₂)
    (hp : s₀ ≤ ‖p₀‖) (hp' : ‖p₀‖ ≤ t₀)
    (hch : FineCharge ν n C L₁ M₃ c₁ η (1/25)) (hv : SpreadCharge ν n ℓ B t₀ M₃)
    (hu : SmallBill ν n η)
    (hh : (ν : Measure RationalField).real
      {X | ¬LocalizedSites X n ℓ p₀ e₀ (motionWidth ν (1/5) n) d B T (P₁ X) (P₂ X)} ≤
      (dyadicSize n)^16) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂
      (meshBill n d B η (stabilityGain Pₐ) (stabilityFactor C L₀ M c L₁ M₃ c₁))
      (UsableSite ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ d B T) := by
  let A := chainFactor C (markingCost (markingRadius L₁ M₃)/c₁) (markingCost (markingRadius L₀ M)/c)
  have ha : 0 < A := chainFactor_pos hC (div_pos (markingCost_pos _) h'.1.2.2.1).le
    (div_pos (markingCost_pos _) h.1.2.2.1).le
  have hf := fineFactor_pos hC h'.1.2.2.1 L₁ M₃
  have hd := h.2.2.2.1
  have hB := h.2.2.2.2.1
  have he : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η ((1:ℝ)/(2*Pₐ)) A)
      (fun o X => TypicalField X ∧
        StableRadii ν n S r₀ H₀ ε ζ θ L₀ M ℓ δ p₀ R K Λ τ₁ τ₂ δ₁ δ₂ o X) :=
    h.stable_cover h' hν hg hC (by linarith only [hη]) hb hb' hP hs hc hα hξ hξ' hδ hδ'
      hR hΛ hsp hr hD ht₁ ht₂ h₁ h₂ hp hp'
  have hg' : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η (1/25) (fineFactor C L₁ M₃ c₁))
      (fun _ X => X ∉ spreadPair ℓ p₀ (30*B) (2*(dyadicSize n)^((1:ℝ)/100))) :=
    ⟨_,fun _ => measurableSet_spreadPair _ _ _ _,
      h'.diameter hν hg hC hη hb' hδ' hp hp' h₁ h₂ hch hv,fun _ _ h _ => h⟩
  have hi := he.add hg' h₁.1 h₂.1 hd hB ha.le hf.le (min_le_left _ _) (min_le_right _ _)
  have hj := hi.add (hu.rivals h₁.1 h₂.1 hd hB hh) h₁.1 h₂.1 hd hB (add_pos ha hf).le
    zero_le_one le_rfl ((min_le_right _ _).trans (by norm_num))
  exact hj.mono le_rfl fun _ _ he =>
    usableSite he.1.1.1 h.2.2.1 hB he.1.1.2 he.2.1 he.2.2 he.1.2

end FPP3
