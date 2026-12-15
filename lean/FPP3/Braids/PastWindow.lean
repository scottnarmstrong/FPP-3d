module

public import FPP3.Braids.IncomingVisit
public import FPP3.Braids.SitePriceControl
public import FPP3.Braids.ActiveSegment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Price oscillation on an incoming interval in the original coordinates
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
variable {S : Finset ℕ} {S' : ℕ → ℚ} {n₀ : ℕ} {ξ₀ : ℝ} {ν' : Measure RationalField}
variable {i' j' : Bool} {a₆ b₆ : ℚ} {K₀ : ℝ} {ν₁ : Measure RationalField}
variable {D₃ c₁ c₂ c₃ K₁ K₂ H₀ H₂ : ℝ} {a' b' s' t' m' l' : ℚ} {w₃ w₄ : RationalTrajectory}
variable {R₀ α₀ γ₀ Λ₀ J₀ ξ₁ : ℝ} {a₇ b₇ s₇ t₇ u₀ : ℚ}


theorem localPoint_dist_le (hW : 0 < W) (hd : dist x y ≤ δ*W) (z : BraidSpace) :
    dist (localPoint W z x) (localPoint W z y) ≤ δ := by
  apply le_of_mul_le_mul_left _ hW
  rw [← worldPoint_dist hW z,worldPoint_local hW,worldPoint_local hW,mul_comm W]
  exact hd

theorem RegularScale.past_mem (h : RegularScale ν X ℓ r t z L₀)
    (hs : localTime r t s ∈ Icc (-2:ℚ) 0) :
    s ∈ Icc (0:ℚ) 1 ∧ |(localTime r t s:ℝ)| ≤ 13 := by
  have hr := h.choose
  obtain ⟨_,_,_,_,ha,hb,_⟩ := h.past hr
  have hu := (Icc_subset_Icc ha hb) hs
  have hv := worldTime_mem hr hu
  rw [worldTime_local hr] at hv
  refine ⟨hv,abs_le.mpr ⟨?_,?_⟩⟩
  · exact_mod_cast (show (-13:ℚ) ≤ localTime r t s by linarith only [hs.1])
  exact_mod_cast (show localTime r t s ≤ (13:ℚ) by linarith only [hs.2])

noncomputable def pastOscillation (L R : ℝ) :=
  |oscillationFactor L 13 (mobilityFactor L 0) * R^((4:ℝ)/5)|

theorem RegularScale.departure_range (h : RegularScale ν X ℓ r t z L₀)
    (hν : MomentLimit ν) (hx : RegularField X) (hL : 0 ≤ L₀) (hℓ : 0 ≤ ℓ)
    (hR : 1 ≤ R) (hv : (r:ℝ)^((21:ℝ)/100)*R ≤ 1) (ha : -2 ≤ localTime r t a)
    (hb : localTime r t b ≤ 0) :
    DepartureRange X a b (closedBall z (R*localWidth ν r))
      (pastOscillation L₀ R*localGauge ν r) := by
  have hr := h.choose
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  obtain ⟨hr',ht,hs,hc,_,_,_⟩ := h.past hr
  have hX := (hx.in_local hν hr hr' t z).2.1
  have hW := localWidth_pos hν hp hr'
  have hQ := localGauge_pos hν hp hr'
  have hh (s : ℚ) (hu : s ∈ Icc a b) :
      s ∈ Icc (0:ℚ) 1 ∧ |(localTime r t s:ℝ)| ≤ 13 := by
    exact h.past_mem (Icc_subset_Icc ha hb (localTime_mem hr t hu))
  intro s o hl hso hu x hx' y hy'
  obtain ⟨hw,h₁⟩ := hh s ⟨hl,hso.trans hu⟩
  obtain ⟨hw',h₂⟩ := hh o ⟨hl.trans hso,hu⟩
  have hd := sitePrice_oscillation hx hν hr hr' ht hX hc hL hℓ hs 0 false
    (localTime_mem hr t hw) (localTime_mem hr t hw') (by norm_num : (1:ℝ) ≤ 13) h₁ h₂ hR
    (x := localPoint (localWidth ν r) z x) (y := localPoint (localWidth ν r) z y)
    (by rw [localPoint_norm hW,div_le_iff₀ hW]; exact mem_closedBall.mp hx')
    (by rw [localPoint_norm hW,div_le_iff₀ hW]; exact mem_closedBall.mp hy') hv
  simp only [sitePrice,Bool.false_eq_true,ite_false,localDeparture,worldTime_local hr,
    worldPoint_local hW,← sub_div,abs_div,abs_of_pos hQ] at hd
  exact (div_le_iff₀ hQ).mp (hd.trans (le_abs_self _))

end FPP3
