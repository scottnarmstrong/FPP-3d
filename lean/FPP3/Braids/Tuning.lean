module

public import FPP3.Braids.TunedRun
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The deterministic conclusion of the two-tube adjustment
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


theorem AdjustedGuide.tuned (ht : AdjustedGuide X Y Φ J τ₀ a₀ z₀ k r W Q R B₁ ω)
    (hl : GuideLayout Φ J τ₀ a₀ z₀ k r W R E) (hu : TubeUnits r W Q P₀ R J)
    (hb : TwoStrengths P₀ H₁ B₁) (hx : RegularField X) (hω : ∀ p, |ω p| ≤ D)
    (hc : BandPrice X (τ₀ 0) (τ₀ k) E r P₀ Q)
    (h₀ : GapScales r J δ M (slotPrice B₁ Q) (K+(D+5*B₁ false*Q)))
    (he : GuideEnds Φ (τ₀ 0) (τ₀ k) δ η)
    (hW : 5*W ≤ η/2) (hε : 5*B₁ false*Q ≤ ε) (hD : D ≤ targetSaving B₁ Q k)
    (hK : 0 ≤ K) (hH : H+(D+5*B₁ false*Q) < K)
    (hk : 0 < k) (hm : BandUniform X (τ₀ 0) (τ₀ k) E M)
    (hs : GuideSeparated Φ (τ₀ 0) (τ₀ k) J δ) :
    TunedBand X Y E (τ₀ 0) (τ₀ k) (fun p => Φ p (τ₀ 0)) (fun p => Φ p (τ₀ k))
      (targetSaving B₁ Q k) H δ η ε ω := by
  refine ⟨ht.1,ht.2.1,ht.fixed hl hu.1,?_,?_⟩
  · intro p
    obtain ⟨w,ha,hb',_,hw⟩ := ht.2.2.1.crossings hk p
    have hh := action_arcCost (hl.1 hk).le hw
    rw [arcCost_ordered _ (hl.1 hk).le,ha,hb'] at hh
    obtain ⟨hp,h₁,h₂,h₃,_⟩ := hb.bounds false
    have h₄ : 0 ≤ B₁ false := by linarith only [hp,h₁,h₂,h₃]
    exact hh.trans (by linarith only [hε,mul_nonneg h₄ hu.range.2.1.le])
  intro s t hst w C hw
  have hh := ht.runBound hl hu hb hx hω hc
  have hg := hs.gaps hl hu hx hm h₀ ht.2.1
  rcases ht.split hl hu hh hg hK hst hw with hv|⟨i,j,l,m,D₁,D₂,D₃,hj,h₁,h₂,h₃,ha,hb',hp,hd⟩
  · exact Or.inl hv
  have hi : i < 2*k := by
    obtain ⟨_,_,u,_,_,_,_,hu,hv,_⟩ := hp
    exact (hu.trans hv).trans_lt hj
  exact Or.inr ⟨l,m,D₁,D₂,D₃,h₁,h₂,h₃,(hl.touch_time hu.1 hi hp.1).1,
    (hl.touch_time hu.1 hj hp.2.1).2.1,hl.touch_mem hu hi hp.1,hl.touch_mem hu hj hp.2.1,
    ha,hb',hd,hp.tuned ht hl hu hb hx hω hc h₀ he hW hε hD hK hH hj⟩

end FPP3
