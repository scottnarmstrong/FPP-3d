module

public import FPP3.Braids.SeparatedIncoming
public import FPP3.Braids.RecordConnections
public import FPP3.Braids.ActivePrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Two witness paths indexed by their starting penalties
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
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}
variable {x₀ y₀ : Bool → BraidSpace} {S₀ : ℝ} {ω : Bool → ℝ}
variable {Φ : Bool → ℚ → BraidSpace} {r₀ : ℚ} {m₀ : ℕ} {ξ : ℝ}
variable {Z₁ : RationalField} {S₁ : ℝ} {μ : Measure RationalField}
    {δ' η' ε' : ℝ} {ω' : Bool → ℝ}
variable {x₁ y₁ : Bool → BraidSpace} {X₀ Y₀ : ℕ → Bool → BraidSpace}
variable {D₅ : ℝ} {ν₀ : ProbabilityMeasure RationalField} {q₁ p₁ : BraidSpace}
    {π₀ : Equiv.Perm Bool} {s₁ t₁ : ℚ} {r' : ℚ}
variable {ℓ τ τ₁ τ₂ δ₁ δ₂ g₁ : ℝ} {a₅ b₅ : ℚ} {w₁ w₂ : RationalTrajectory}
variable {Γ : Bool → RationalTrajectory} {p₂ : BraidSpace} {τ₀ : ℝ} {β₁ β₂ : ℝ}


noncomputable def familyCenter (p : BraidSpace) (i : Bool) := if i then p else 0

def WitnessPair (X : RationalField) (ℓ : ℝ) (p : BraidSpace) (t : ℚ) (z : BraidSpace)
    (D K : ℝ) (Γ : Bool → RationalTrajectory) :=
  (∀ i, FreeNear X ℓ (familyCenter p i) K (Γ i) ∧ dist (Γ i t) z ≤ D) ∧
  Disjoint (trackGraph 0 t (Γ true)) (trackGraph 0 t (Γ false))

theorem RivalPrefixes.witness (h : RivalPrefixes X ℓ 0 p₁ t z D K) :
    ∃ Γ, WitnessPair X ℓ p₁ t z D K Γ := by
  obtain ⟨w,w',hw,hw',hx,hy,hd⟩ := h
  refine ⟨fun i => if i then w' else w,?_,hd.symm⟩
  intro i
  cases i
  · exact ⟨hw,hx⟩
  exact ⟨hw',hy⟩

theorem WitnessPair.visit (h : WitnessPair X ℓ p₁ t z D K Γ)
    (hW : 0 < localWidth ν r) (ht : t ∈ Icc (0:ℚ) 1) (hD : D ≤ H*localWidth ν r)
    (hK : K ≤ τ*localGauge ν r) (i : Bool) :
    SiteVisit ν X ℓ (familyCenter p₁ i) r t z H τ (Γ i) := by
  refine ⟨(h.1 i).1.mono hK,0,by norm_num,?_,?_⟩
  · simpa only [worldTime,mul_zero,zero_add] using ht
  rw [localTrack,localPoint_norm hW,div_le_iff₀ hW]
  simpa only [worldTime,mul_zero,zero_add] using (h.1 i).2.trans hD

theorem WitnessPair.incoming (h : WitnessPair X ℓ p₁ t z D K Γ)
    (hx : TypicalField X) (hν : MomentLimit ν) (hℓ : 1 ≤ ℓ)
    (hr : 0 < r) (hc : RegularScale ν X ℓ r t z L₀) (hL : 0 ≤ L₀)
    (hD : D ≤ localWidth ν r) (hK : K ≤ localGauge ν r) (i : Bool) :
    LocalPathWindow (localField ν hr t z X) (-2) 0 L₀ 1 13 (visitBound L₀ 1)
      (localTrack (localWidth ν r) r t z (Γ i)) := by
  have hh := hc.past hr
  have hv := h.visit (localWidth_pos hν (by exact_mod_cast hr : (0:ℝ) < r) hh.1)
    hh.2.1 (hD.trans_eq (one_mul _).symm) (hK.trans_eq (one_mul _).symm) i
  exact hv.incoming hx hν hℓ hr hc hL le_rfl le_rfl

theorem spaced_local (hW : 0 < W)
    (hx : ∀ i, ‖localTrack W r t z (Γ i) a‖ ≤ R)
    (hd : σ ≤ dist (localTrack W r t z (Γ true) a) (localTrack W r t z (Γ false) a)) :
    SpacedPair z (R*W) (σ*W) (fun i => Γ i (worldTime r t a)) := by
  constructor
  · intro i
    have hh := hx i
    rw [localTrack,localPoint_norm hW,div_le_iff₀ hW] at hh
    exact hh
  rw [mul_comm,← localTrack_at_dist hW]
  exact mul_le_mul_of_nonneg_left hd hW.le

end FPP3
