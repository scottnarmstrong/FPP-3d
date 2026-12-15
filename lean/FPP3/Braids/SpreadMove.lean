module

public import FPP3.Braids.RetainedDiameter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Propagation of a global diameter violation through a successful move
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


theorem ControlledMove.spread (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀) (hM : H ≤ M)
    (ht : t ∈ Icc (0:ℚ) 1) (hm : MarkLevel L₀ H ε ζ θ)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hu : UnitEnvelope X K) (hK : 1 ≤ K) (hp : ‖p₀‖ ≤ R)
    (hV : V ≤ 1) (hd : V+10*M*localGauge ν r ≤ D)
    (hδ : 2*freeControl K R*√(24*(r:ℝ)) ≤ δ)
    (hw : X ∈ measuredSpread ℓ p₀ V (2*δ)) :
    Z₀ ∈ measuredSpread ℓ p₀ D δ := by
  obtain ⟨hH,_,_,hε,hζ,_,he,_⟩ := hm
  obtain ⟨w,v,hw,hv,l,hl,hd'⟩ := (measuredSpread_iff hx hℓ).mp hw
  obtain ⟨w',ha,hw'⟩ := h.near hν hr' hL ht hH hM hy hε.le hζ he hx hℓ hw hd
  obtain ⟨v',hb,hv'⟩ := h.near hν hr' hL ht hH hM hy hε.le hζ he hx hℓ hv hd
  have hc := zero_le_one.trans (freeControl_bounds (zero_le_one.trans hK)
    ((norm_nonneg _).trans hp)).1
  obtain ⟨l',hl',hg⟩ := ha.retained hb (hw.control hx.1.1 hu hK hℓ hp hV).2.2
    (hv.control hx.1.1 hu hK hℓ hp hV).2.2 hc (le_max_left _ _) (mark_duration _ _) hl
  refine (measuredSpread_iff h.1.2.1 hℓ).mpr ⟨w',v',hw',hv',l',hl',?_⟩
  linarith only [hδ,hd',hg]

end FPP3
