module

public import FPP3.Braids.SpreadPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Counting fine marks with an additional spread test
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


def SpreadCharge (ν : ProbabilityMeasure RationalField) (n : ℕ) (ℓ B R M : ℝ) :=
  ∃ K : ℝ, 1 ≤ K ∧
  (ν : Measure RationalField).real {X | ¬UnitEnvelope X K} ≤ (dyadicSize n)^16 ∧
  30*B ≤ 1 ∧
  (∀ u : ℝ, 0 < u → u ≤ (dyadicSize n)^((3:ℝ)/4) →
    30*B+10*M*localGauge ν u ≤ (dyadicSize n)^((3:ℝ)/20) ∧
    2*freeControl K R*√(24*u) ≤ (dyadicSize n)^((1:ℝ)/100)) ∧
  ∀ p : BraidSpace, ‖p‖ ≤ R →
    (ν : Measure RationalField).real (spreadPair ℓ p
      ((dyadicSize n)^((3:ℝ)/20)) ((dyadicSize n)^((1:ℝ)/100))) ≤ (dyadicSize n)^((1:ℝ)/25)

theorem spread_charge (hν : MomentLimit ν) (hα : 0 ≤ α) (hγ : 0 ≤ γ) (hR : 0 ≤ R) (hM : 0 ≤ M) :
    ∀ᶠ n in atTop, SpreadCharge ν n (meshSteepness α (dyadicSize n))
      (meshPrice ν (1/5) γ n) R M := by
  obtain ⟨K,hK,hh⟩ := hν.1.mesh_budget
  filter_upwards [dyadicSize_small.eventually (hh 16 (by norm_num)),fine_spread_motion hK hR,
    fine_spread_price hν hγ hM,spreadPair_prob hν hα hR] with n hn hm hp he
  refine ⟨meshBudget K (dyadicSize n),one_le_meshBudget hK _,?_,hp.1,
    fun u hu hi => ⟨hp.2 u hu hi,hm u hi⟩,he⟩
  rw [← Real.rpow_natCast]
  exact_mod_cast hn

theorem ReadyRadius.spread (h : ReadyRadius ν n r₀ H₀ ε ζ θ L₀ M ℓ p₀ k o₀ X)
    (hν : MomentLimit ν) (hL : 0 ≤ L₀) (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hu : UnitEnvelope X K) (hK : 1 ≤ K) (hp : ‖p₀‖ ≤ R)
    (hV : V ≤ 1) (hd : V+10*M*localGauge ν (r₀ k) ≤ D)
    (hδ : 2*freeControl K R*√(24*(r₀ k:ℝ)) ≤ δ)
    (hw : X ∈ spreadPair ℓ p₀ V (2*δ))
    (hr : 0 < r₀ k)
    (hm : ControlledMove ν hr (H₀ k) ε ζ L₀ (meshSiteTime o₀) (meshSitePoint o₀) X Y Z₀) :
    Z₀ ∈ spreadPair ℓ p₀ D δ := by
  obtain ⟨_,hr',hM,hl,hy,_⟩ := h
  have ht : meshSiteTime o₀ ∈ Icc (0:ℚ) 1 := hatTime_mem (by positivity) _
  rcases hw with ha|ha
  · have hh : ‖(0:BraidSpace)‖ ≤ R := by simpa only [norm_zero] using (norm_nonneg _).trans hp
    exact .inl (hm.spread hν hr' hL hM ht hl hy hx hℓ hu hK hh hV hd hδ ha)
  exact .inr (hm.spread hν hr' hL hM ht hl hy hx hℓ hu hK hp hV hd hδ ha)

end FPP3
