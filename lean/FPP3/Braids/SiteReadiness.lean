module

public import FPP3.Braids.WinnerDefect
public import FPP3.Braids.MeshConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditions for applying the deterministic localization simultaneously
-/

@[expose] public section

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
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


def SiteReady (X : RationalField) (n : ℕ) (ℓ d₀ B t s H : ℝ) : Prop :=
  RegularField X ∧ (∃ K, UnitEnvelope X K) ∧ MeshProfiles X n ℓ d₀ B ∧
  ∀ p : BraidSpace, ‖p‖ ≤ t → ∀ w, FreeNear X ℓ p 1 w →
    TracksIn 0 1 ((2:ℝ)^n) w ∧
    ∀ a ∈ Icc (0:ℚ) 1, (a:ℝ) ≤ H → dist (w a) p < s/4

theorem siteReady_of_envelope (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (hs : 0 < s)
    (hp : MeshProfiles X n ℓ d₀ B)
    (ha : freeControl K t ≤ (2:ℝ)^n)
    (he : 8*(2*K+2*t+5)/priceBarrier (s/8) < ℓ)
    (hm : freeControl K t * √H ≤ s/8) :
    SiteReady X n ℓ d₀ B t s H := by
  refine ⟨hX,⟨K,h⟩,hp,fun p ht w hw => ?_⟩
  have hh := (hw.control hX.1 h hK hℓ ht le_rfl).2.1
  refine ⟨fun a hu => (hh a hu).trans ha,fun a hu hv => ?_⟩
  have hi := hw.initial_step hX.1 h hK hℓ ht le_rfl (by positivity : 0 < s/8) he hm hu hv
  linarith only [hi]

theorem SiteReady.window (h : SiteReady X n ℓ d₀ B t s H)
    (hw : UniqueFree X ℓ p w) (hp : ‖p‖ ≤ t) (hd : 0 ≤ d₀) (hd' : d₀ ≤ 1) (hj : j ≤ 2^n) :
    WinnerWindow X (2^n) j ℓ p ((2:ℝ)^n) d₀ B w :=
  ⟨h.1,h.2.1,hw,h.2.2.1.window hd (hd'.trans (one_le_pow₀ (by norm_num))) hj,
    (h.2.2.2 _ hp _ (hw.1.increase zero_le_one)).1 _ (hatTime_mem (by positivity) _)⟩

end FPP3
