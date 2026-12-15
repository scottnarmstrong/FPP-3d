module

public import FPP3.Braids.PrefixCost
public import FPP3.Braids.ActivePrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint prefixes survive to the left face and meet by the end of the crossing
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


theorem PricedUse.changes (h : PricedUse X Y Z₀ a b d' e' z R U L₀ H Q ε ζ)
    (hl : MarkLevel L₀ H ε ζ θ) (hL : 0 ≤ L₀) (hQ : 0 < Q) (hM : H ≤ M)
    (h₁ : PrefixSaving X Z₀ ℓ p₀ a (markSaving L₀ H Q) w)
    (h₂ : PrefixSaving X Z₀ ℓ q₀ a (markSaving L₀ H Q) w')
    (hℓ : 1 ≤ ℓ) (hd : 0 ≤ d') (ha : a ≤ t)
    (hs : Disjoint (trackGraph 0 t w) (trackGraph 0 t w')) :
    SeparateUntil Z₀ ℓ p₀ q₀ (θ*H*Q) a ∧ ¬SeparateUntil Z₀ ℓ p₀ q₀ (θ*H*Q) e' ∧
    ∀ f, FreeNear Z₀ ℓ p₀ (θ*H*Q) f →
      CaughtSegment Y Z₀ d' e' z R ((1-ε)*H*Q) ℓ p₀ (2*M*Q) f := by
  have hp := fun {f} (hf : FreeNear Z₀ ℓ p₀ (θ*H*Q) f) => h.caught hl hL hQ hM h₁ hℓ hf
  refine ⟨?_,?_,fun _ hf => hp hf⟩
  · obtain ⟨f,hf,hf'⟩ := h.witness hl hL hQ h₁ hℓ
    obtain ⟨g,hg,hg'⟩ := h.witness hl hL hQ h₂ hℓ
    refine ⟨f,g,hf',hg',?_⟩
    rw [← trackGraph_eqOn hf,← trackGraph_eqOn hg]
    exact hs.mono (trackGraph_mono le_rfl ha _) (trackGraph_mono le_rfl ha _)
  rintro ⟨f,g,hf,hg,hg'⟩
  exact h.2.2.2.2.2.2.1.caught_meet (hp hf) (h.caught hl hL hQ hM h₂ hℓ hg) hd hg'

theorem ControlledMove.priced (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hl : MarkLevel L₀ H ε ζ θ) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hx : TypicalField X) :
    let y := markCenter r (localWidth ν r) t z
    PricedUse X Y Z₀ (markStart r y) (markStop r y) (innerStart r y) (innerStop r y)
      (centerPosition (localWidth ν r) y) (H/2*localWidth ν r)
      (replacementBall ν r L₀ M y) L₀ H (localGauge ν r) ε ζ := by
  obtain ⟨hH,_,_,hε,hζ,_,he,_⟩ := hl
  exact ⟨h.renewed hν hr' hL ht (by linarith only [hH]) hM hy hx,
    h.lowered hν hr' hL ht hH hM hy hε.le hζ.2 he⟩

end FPP3
