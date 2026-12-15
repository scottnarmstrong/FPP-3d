module

public import FPP3.Braids.PriceStable
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform stability under arbitrary continuous endpoint prices
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}


theorem price_stability_at (hρ : 0 < ρ) (hr : ρ ≤ 1/3) (a : ℚ)
    (hs : 0 < s) (hm : 0 < m) (hB : 0 ≤ B) (hD : B < D) (H : ℝ)
    (hδ : 0 < δ) (hℓ : 0 < ℓ) (hε : 0 < ε) :
    ∃ τ₀ : ℝ, 0 < τ₀ ∧ ∀ ν : ProbabilityMeasure RationalField, RecordLaw ν ρ →
      ∀ b : ℚ, s ≤ (b:ℝ)-a → b ≤ a+m → ∀ G₀ : BraidPair → ℝ, Continuous G₀ →
      (ν : Measure RationalField).real {X | ¬ PriceStable X a b G₀ B D H τ₀ δ ℓ} ≤ ε := by
  have he : 0 < ε/3 := by positivity
  obtain ⟨K,hK,henv⟩ := linear_envelope_tail hρ (by linarith) he m
  let R := actionModulus m K B H
  have hR : 0 ≤ R := Real.sqrt_nonneg _
  obtain ⟨h,hh,hs',hℓ',hd⟩ := meeting_scale hs hℓ hδ hR
  let N := ⌈(m:ℚ)/h⌉₊
  obtain ⟨γ,hγ,hc⟩ := clashNet_small hρ hr a hh N hB (H+2*(K*(1+2*B))) he
  have ht : (0:ℝ) < m := by exact_mod_cast hm
  obtain ⟨n,hn,hn'⟩ := holder_mesh_size ht (show 0 ≤ R+(2*B/s)*√(m:ℝ) by positivity)
    (show 0 < γ/2 by positivity)
  obtain ⟨τ₀,hτ,ht'⟩ := residual_mesh hB hD ht (n+1)
    (show 0 < γ/2 by positivity) he
  refine ⟨τ₀,hτ,?_⟩
  intro ν hν b hl hb G₀ hg
  have hab : a < b := by exact_mod_cast (show (a:ℝ) < b from sub_pos.mp (hs.trans_le hl))
  have hT : (b:ℝ)-a ≤ m := by
    have hu : (b:ℝ) ≤ a+m := by exact_mod_cast hb
    linarith
  have hN : b ≤ a+(N:ℚ)*h :=
    hb.trans (add_le_add le_rfl ((div_le_iff₀ hh).mp (Nat.le_ceil _)))
  have hz := hν.scaled hr
  have h₃ := ht' ν hz.perturbation a b hab hT G₀ hg (timeNet a b n) (timeNet_mem hab hn)
  refine three_errors ?_ (henv ν hz a) (hc ν hν) h₃
  intro X hx hx' hx'' he'
  have hu : LinearEnvelope X a (a+m) K := not_not.mp hx
  exact he' (priceStable_of_mesh hab hs hl hT hB (hu.restrict le_rfl hb) hK rfl
    hh hs' hℓ' hd hN hn hn' hx' hx'')

end FPP3
