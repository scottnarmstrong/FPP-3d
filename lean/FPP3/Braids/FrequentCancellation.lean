module

public import FPP3.Braids.MatchedCancellation
public import FPP3.Braids.PositiveSiteSum
public import FPP3.Braids.SiteSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cancellation contradicts an eventual positive signed derivative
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


theorem DecisionPlan.frequent (h : DecisionPlan ν N m Pₐ C Z L₀ L₁ σ D₄ M H D δ η ε J τ₁ τ₂ p₀)
    (hν : MomentLimit ν) (hp : ProfilePowers ν (1/5) α γ)
    (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀) (hU : 0 < U₀)
    (hK : 0 < K) (hα₀ : 0 < α₀)
    (hr : SiteSeries ν e₀ s₀ t₀ α γ α₀ (1/200) K L₀
      (visitBound L₀ 1+1) τ₁ τ₂ (σ/2) (J/8))
    (hx : ∀ᶠ n in atTop, DecisionSupply ν N K C Z L₀ σ D₄ M H D δ η ε p₀ n) :
    ∃ᶠ n in atTop, ¬ SiteObstruction ν e₀ s₀ t₀ U₀ (1/5) α γ n := by
  obtain ⟨β₀,hβ,hf⟩ := hr
  obtain ⟨a₀,ha⟩ := delay_step Pₐ
  have hN := h.2.1
  have hP := h.2.2.2.1
  have hu : 0 < (K/2*((p₀/2)^2)/(N:ℝ)) := by positivity
  obtain ⟨θ,b₀,hg⟩ := tilt_gain hβ ha.1 hu
  obtain ⟨F₀,hF,hy⟩ := hf b₀ hg.2.1
  obtain ⟨_,_,_,_,hJ,_,_,_,_,_,hε,_⟩ := h.1
  have hα' : 0 ≤ α := by linarith only [hα]
  have hw := hp.mesh_winner hν hα hγ ht
  have hc := decision_room hν hα' hγ hα₀ hJ hε L₀ D₄
  have hb := small_bill hν hg.2.1.1.le
  have hz := hg.small hν hγ hF hU
  refine (hy.and_eventually (hx.and (hw.and (hc.and (hb.and
    (hz.and (eventually_ge_atTop 1))))))).mono ?_
  rintro n ⟨hn₀,hn₁,hn₂,hn₃,hn₄,hn₅,hn⟩ ho
  obtain ⟨r,⟨hs',ht'⟩,P₃,P₄,h₃,h₄,he'⟩ := ho.witness hν hα'
  have hu' : ‖r • e₀‖ = r := by
    rw [norm_smul,he,mul_one,Real.norm_of_nonneg (hs.trans hs').le]
  have hl := meshSteepness_one hα' (dyadicSize_pos n) (dyadicSize_le n)
  have hd := meshEntrance_pos hν (by norm_num : (1:ℝ)/5 ≤ 1/3) γ n
  have hB := meshPrice_pos hν (by norm_num : (1:ℝ)/5 ≤ 1/3) (2*γ+1) n
  have hl' := h.cancel hν hl hK hn hB hd
    (hs'.le.trans_eq hu'.symm) (hu'.le.trans ht'.le) h₃ h₄ hn₀ hn₃ hn₁ hn₄
    (hn₂ _ (hu'.le.trans ht'.le) _ _ h₃ h₄) ha ⟨hg.1.1.le,hg.1.2⟩
  exact he'.not_ge (hl'.trans hn₅)

end FPP3
