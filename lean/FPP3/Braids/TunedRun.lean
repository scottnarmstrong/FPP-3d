module

public import FPP3.Braids.TunedBand
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A competitive path follows one assignment with the correct offset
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


def GuideEnds (Φ : Bool → ℚ → BraidSpace) (a b : ℚ) (δ η : ℝ) : Prop :=
  ∀ p s t, a ≤ s → s ≤ t → t ≤ b → (t:ℝ)-s ≤ δ → dist (Φ p s) (Φ p t) ≤ η/2

theorem PaidRun.tuned
    (h : PaidRun Y Φ J a₀ z₀ r W (slotPrice B₁ Q) K i₀ j₀ s t x y C)
    (ht : AdjustedGuide X Y Φ J τ₀ a₀ z₀ k r W Q R B₁ ω)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hx : RegularField X) (hω : ∀ p, |ω p| ≤ D)
    (hc : BandPrice X (τ₀ 0) (τ₀ k) E r P₀ Q)
    (h₀ : GapScales r J δ M (slotPrice B₁ Q) (K+(D+5*B₁ false*Q)))
    (he : GuideEnds Φ (τ₀ 0) (τ₀ k) δ η)
    (hW : 5*W ≤ η/2) (hε : 5*B₁ false*Q ≤ ε) (hD : D ≤ targetSaving B₁ Q k)
    (hK : 0 ≤ K) (hH : H+(D+5*B₁ false*Q) < K)
    (hj : j₀ < 2*k) (hC : C ≤ -targetSaving B₁ Q k+H) :
    (s:ℝ)-τ₀ 0 ≤ δ ∧ (τ₀ k:ℝ)-t ≤ δ ∧
    ∃ p, dist x (Φ p (τ₀ 0)) ≤ η ∧ dist y (Φ p (τ₀ k)) ≤ η ∧
      -targetSaving B₁ Q k+ω p-ε ≤ C := by
  have hh := ht.runBound hl hu hb hx hω hc
  have hC' : C < -slotPrice B₁ Q*k-(D+5*B₁ false*Q)+K := by
    change C ≤ -(slotPrice B₁ Q*k)+H at hC
    linarith only [hC,hH]
  obtain ⟨heq,hw⟩ := h.clean hh hj h₀.1.le hC'
  have hf : 0 ≤ D+5*B₁ false*Q := by
    have h₁ := (abs_nonneg _).trans (hω true)
    obtain ⟨hp,h₂,h₃,h₄,_⟩ := hb.bounds false
    have h₅ : 0 ≤ B₁ false := by linarith only [hp,h₂,h₃,h₄]
    have h₆ := hu.range.2.1
    positivity
  have hd := h.end_times hl hh hj h₀ hu.1 hK hf hC'
  obtain ⟨hs,ht',l,d,z,C₁,C₂,hi,hj',h₁',h₂',_⟩ := h
  have hij := hi.trans hj'
  have hi' := hij.trans_lt hj
  obtain ⟨ha,hb',_⟩ := hl.touch_time hu.1 hi' hs
  obtain ⟨ha',hc',_⟩ := hl.touch_time hu.1 hj ht'
  have hm : (s:ℝ)-τ₀ 0 ≤ δ := by
    linarith only [hd,show (t:ℝ) ≤ τ₀ k by exact_mod_cast hc']
  have hn : (τ₀ k:ℝ)-t ≤ δ := by
    linarith only [hd,show (τ₀ 0:ℝ) ≤ s by exact_mod_cast ha]
  refine ⟨hm,hn,guideColor i₀,?_,?_,?_⟩
  · have h₁ := he (guideColor i₀) _ _ le_rfl ha hb' hm
    have h₂ := (hl.touch_point hu hi' hs).1.trans hW
    exact (dist_triangle_right _ _ _).trans
      ((add_le_add h₂ h₁).trans_eq (add_halves _))
  · rw [heq]
    have h₁ := he (guideColor j₀) _ _ ha' hc' le_rfl hn
    have h₂ := (hl.touch_point hu hj ht').1.trans hW
    exact (dist_triangle _ _ _).trans
      ((add_le_add h₂ h₁).trans_eq (add_halves _))
  have h₁ := ht.2.2.1.run hl hu hb hx hc ht.1.1 ht.2.1 hi' hj heq hs ht'
    (h₁'.trans h₂') hw
  have h₂ := guideTarget_full hij hj ((le_abs_self _).trans ((hω (guideColor i₀)).trans hD))
  linarith only [h₁,h₂,hε]

end FPP3
