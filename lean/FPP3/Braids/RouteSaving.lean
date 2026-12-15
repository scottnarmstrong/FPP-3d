module

public import FPP3.Braids.MarkRoute
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Both near witnesses can use the same conditioned crossing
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


theorem ControlledMove.saving (h : ControlledMove ν hr H ε ζ L₀ t z X Y Z₀)
    (hν : MomentLimit ν) (hr' : (r:ℝ) ≤ 1) (hL : 0 ≤ L₀)
    (ht : t ∈ Icc (0:ℚ) 1) (hH : 8 ≤ H) (hM : H ≤ M)
    (hy : centerValid r (markCenter r (localWidth ν r) t z))
    (hε : ε ≤ 1) (hζ : ζ ≤ 1) (he : markError L₀ H ≤ H)
    (hx : TypicalField X) (hℓ : 1 ≤ ℓ)
    (hb : markReach L₀ 1 1 ≤ 2*H^3)
    (hv : localSlope ν r ℓ ≤ (r:ℝ)^((21:ℝ)/100))
    (hw : FreeNear X ℓ p₀ V w) (hV : V ≤ localGauge ν r)
    (hd : dist (w t) z ≤ localWidth ν r) :
    let y := markCenter r (localWidth ν r) t z
    PrefixSaving X Z₀ ℓ p₀ (markStart r y)
      ((-H + 5*markError L₀ H + (markReach L₀ 1 1)^2 + 1)*localGauge ν r) w := by
  let W := localWidth ν r
  let y := markCenter r W t z
  let c := centerPosition W y
  let B := markReach L₀ 1 1
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hH' : 2 ≤ H := by linarith only [hH]
  have h₀ := h.renewed hν hr' hL ht hH' hM hy hx
  have h₁ := h.lowered hν hr' hL ht hH hM hy hε hζ he
  have h₂ := h.2.1.markErrorControl hν hr' hL ht hH'
  have h₃ := h.2.2.markErrorControl hν hr' hL ht hH'
  have h₄ (l : ℚ) (hl : l ∈ Icc (markStart r y) (markStop r y)) :
      dist (w l) c ≤ B*W :=
    hw.in_mark hx hℓ hν hr hr' ht h.2.1 hL zero_le_one (by rwa [one_mul]) hv
      le_rfl rfl (siteTime_in_mark hr ht z W) hl (by rwa [one_mul])
  have ha := left_mem_Icc.mpr (mark_order hr hy).le
  have hs := returnTime_mem hr hy
  have h₅ := h₄ _ ha
  have h₆ := h₄ _ ⟨hs.1.le,hs.2⟩
  have h₇ := mul_le_mul_of_nonneg_right hb hW.le
  obtain ⟨hl,hu⟩ := mark_durations hr hy
  have h₈ := h₁.connections (CylinderError.mono h₃ le_rfl hs.2 le_rfl le_rfl)
    hp hQ (localWidth_sq hν hp hr') hl hu h₇ h₅ h₆
  have hw' := (freeNear_iff_action hx.1.1 hx.2 hℓ).mp hw
  have ha' : 0 ≤ markStart r y := le_max_left _ _
  obtain ⟨f,hf,hf'⟩ := h₀.route h.1.2.1.1.1 h.1.2.2.2.2.1.1 ha' hs.1 hs.2
    (min_le_left _ _) h₂ hw' (h₅.trans h₇) (h₆.trans h₇) h₈
  refine ⟨f,hf,hf'.raise ?_⟩
  rw [initialPrice,initialPrice,← hf (left_mem_Icc.mpr ha')]
  unfold B at *
  linarith only [hV]

end FPP3
