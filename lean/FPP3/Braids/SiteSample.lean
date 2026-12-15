module

public import FPP3.Braids.SiteInput
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A catalogue with total mass control and stable occupied sites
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


def SiteSample (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ d B : ℝ)
    (e : BraidSpace) (s t a b c L H τ₁ τ₂ δ₁ δ₂ η β C : ℝ) :=
  ∃ (S : Finset ℕ) (r₀ : ℕ → ℚ), CoarseRows ν n a b c S r₀ ∧
  ∀ p : BraidSpace, s ≤ ‖p‖ → ‖p‖ ≤ t →
    ∀ P₁ P₂, Optimum ν ℓ 0 P₁ → Optimum ν ℓ p P₂ →
    totalMeshMass ν n ℓ p e d B P₁ P₂ ≤ meshBill n d B η 0 C ∧
    MeshLoss ν n ℓ p e d B P₁ P₂ (meshBill n d B η β C)
      (SiteInput ν n S r₀ ℓ p L H τ₁ τ₂ δ₁ δ₂ d B)

noncomputable def sampleFactor (C L M c L₁ M₃ c₁ : ℝ) :=
  max (fineFactor C L₁ M₃ c₁) (stabilityFactor C L M c L₁ M₃ c₁)

theorem sampleFactor_pos (hC : 1 ≤ C) (hc₁ : 0 < c₁) (L M c L₁ M₃ : ℝ) :
    0 < sampleFactor C L M c L₁ M₃ c₁ :=
  (fineFactor_pos hC hc₁ _ _).trans_le (le_max_left _ _)

theorem PreparedRows.sample
    (h : PreparedRows ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ δ₀ ε ζ θ c L₀ M₄ M S r₀ H₀)
    (h' : PreparedRows ν n ℓ d B e₀ s₀ t₀ (1-η) b₁' δ₃ δ₄ ε ζ θ c₁ L₁ M₀ M₃ S₁ r₁ H₁)
    (hν : MomentLimit ν) (hg : GaugeRatioControl ν (1/5) (11/20) C) (hC : 1 ≤ C)
    (hη : η ≤ 1/4) (hb : b₀ ≤ 1) (hb' : b₁' ≤ 1) (hP : 0 < Pₐ)
    (hs : TerminalSpacing ν n η b₀ M₃)
    (hc : CoarseCharge ν n Pₐ (δ*δ₀) C (markingCost (markingRadius L₁ M₃)/c₁)
      (markingCost (markingRadius L₀ M)/c) η)
    (hα : 0 < δ*δ₀) (hξ : 0 ≤ ξ)
    (hξ' : markingCost (markingRadius L₀ M)/c*ξ ≤ Real.exp (-4/(δ*δ₀)))
    (hδ : 0 ≤ δ) (hδ' : δ₃ ≤ 1) (hδ'' : δ ≤ 1/200) (hH : 1 ≤ H)
    (hsp : AlarmSpacing ν L₀ M (visitModulus L₀ H) τ₁ τ₂ δ₁ δ₂ Pₐ)
    (hr : RecordedRows ν S r₀) (hD : 3*(visitBound L₀ H+1) < M₄^3)
    (ht₁ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₁ δ₁ ξ) (ht₂ : CoarseTolerance (visitBound L₀ H+1) (visitAction L₀ H+3) τ₂ δ₂ ξ)
    (hch : FineCharge ν n C L₁ M₃ c₁ η (1/25)) (hv : SpreadCharge ν n ℓ B t₀ M₃)
    (hu : SmallBill ν n η) (hz : FineCharge ν n C L₁ M₃ c₁ η 0)
    (hh : ∀ p : BraidSpace, s₀ ≤ ‖p‖ → ‖p‖ ≤ t₀ →
      ∀ P₁ P₂, Optimum ν ℓ 0 P₁ → Optimum ν ℓ p P₂ →
      (ν : Measure RationalField).real
      {X | ¬LocalizedSites X n ℓ p e₀ (motionWidth ν (1/5) n) d B T (P₁ X) (P₂ X)} ≤
      (dyadicSize n)^16) :
    SiteSample ν n ℓ d B e₀ s₀ t₀ a₀ b₀ δ₀ L₀ H (min 1 τ₁) (min 1 τ₂)
      δ₁ δ₂ η (stabilityGain Pₐ) (sampleFactor C L₀ M c L₁ M₃ c₁) := by
  have ha := h.coarse hν hb hr
  have hdf := h.2.2.2.1
  have hB := h.2.2.2.2.1
  refine ⟨S,r₀,ha,?_⟩
  intro p hp hp' P₁ P₂ h₁ h₂
  constructor
  · have he := h'.total hν hg hC (by linarith only [hη]) hb' hδ' hp hp' h₁ h₂ hz
    refine le_trans ?_ (meshBill_mono (n:=n) hdf hB (fineFactor_pos hC h'.1.2.2.1 _ _).le
      (le_max_left _ _) le_rfl)
    simpa only [meshBill,zero_sub,neg_mul] using he
  have he := h.usable h' hν hg hC hη hb hb' hP hs hc hα hξ hξ' hδ hδ'
    (le_add_of_le_of_nonneg (visitBound_one _ hH) zero_le_one) (visitModulus_nonneg _ _)
    hsp hr hD ht₁ ht₂ h₁ h₂ hp hp' hch hv hu (hh p hp hp' P₁ P₂ h₁ h₂)
  exact he.mono (meshBill_mono hdf hB
    (stabilityFactor_pos hC h.1.2.2.1 h'.1.2.2.1 _ _ _ _).le (le_max_right _ _) le_rfl)
      (fun _ _ h' => h'.input hν h.2.2.1 h.2.1 hH hδ'' ha)

end FPP3
