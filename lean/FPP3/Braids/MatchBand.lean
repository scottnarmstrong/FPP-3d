module

public import FPP3.Braids.MatchPlan
public import FPP3.Braids.ReturnedWindow
public import FPP3.Braids.PastMotion
public import FPP3.Braids.IncomingFace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometry and premises for an outgoing window in a separated band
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
variable {D' K' R' H' C' : ℝ} {ν₂ : Measure RationalField}


def PlacedBand (r t a b s : ℚ) : Prop :=
  a < b ∧ b ≤ a+r ∧ -2 ≤ localTime r t a ∧ localTime r t b ≤ -3/4 ∧
  localTime r t s ∈ Icc (-1/5:ℚ) 0

theorem incoming_placed (hr : 0 < r) (t : ℚ) (k : ℕ) (hN : 0 < N) (i : Fin N)
    (hs : localTime r t s ∈ Icc (-1/5:ℚ) 0) :
    PlacedBand r t (incomingFace r t k N i.val) (incomingFace r t k N (i.val+1)) s := by
  have ha := (incomingFace_local hr t k hN i.isLt.le).1
  have hb := (incomingFace_local hr t k hN i.isLt).2
  refine ⟨incomingFace_strict hr t k hN (Nat.lt_succ_self _),?_,by linarith only [ha],hb,hs⟩
  rw [localTime,le_div_iff₀ hr] at ha
  rw [localTime,div_le_iff₀ hr] at hb
  linarith only [ha,hb,hr]

theorem PlacedBand.times (h : PlacedBand r t a b s) (hc : RegularScale ν X ℓ r t z L₀) :
    0 ≤ a ∧ a < b ∧ b ≤ a+r ∧ b < s ∧ s ≤ 1 ∧ b ≤ worldTime r t (-2/5) ∧
    worldTime r t (-1/5) ≤ s ∧ localTime r t a ∈ Icc (-2:ℚ) 0 ∧
    localTime r t b ∈ Icc (-2:ℚ) (-3/4) ∧ localTime r t s ∈ Icc (-2:ℚ) 0 := by
  obtain ⟨hab,hr',ha,hb,hs⟩ := h
  have hr := hc.choose
  have hm := localTime_strict hr t
  have he := hm hab
  have h₁ : localTime r t a ∈ Icc (-2:ℚ) 0 := ⟨ha,by linarith only [hb,he]⟩
  have h₂ : localTime r t s ∈ Icc (-2:ℚ) 0 := ⟨by linarith only [hs.1],hs.2⟩
  refine ⟨(hc.past_mem h₁).1.1,hab,hr',hm.lt_iff_lt.mp (by linarith only [hb,hs.1]),
    (hc.past_mem h₂).1.2,hm.le_iff_le.mp ?_,hm.le_iff_le.mp ?_,h₁,⟨ha.trans he.le,hb⟩,h₂⟩
  · rw [localTime_world hr]; linarith only [hb]
  rw [localTime_world hr]; exact hs.1

def MatchBand (ν : ProbabilityMeasure RationalField) (X : RationalField) (ℓ : ℝ)
    (p z : BraidSpace) (r t a b s : ℚ) (L σ D₄ ε J τ₁ τ₂ D K : ℝ)
    (Γ : Bool → RationalTrajectory) : Prop :=
  TypicalField X ∧ 1 ≤ ℓ ∧
  StableScale ν X ℓ p r t z L (visitBound L 1+1) τ₁ τ₂ (σ/2) (J/8) ∧
  WitnessPair X ℓ p t z D K Γ ∧ D ≤ J/8*localWidth ν r ∧ K ≤ ε*localGauge ν r ∧
  (r:ℝ)^((21:ℝ)/100)*matchExtent L D₄ ≤ 1 ∧ PlacedBand r t a b s ∧
  |(localTime r t s:ℝ)| ≤ J ∧ visitModulus L 1*√|(localTime r t s:ℝ)| ≤ J/8 ∧
  SpacedPair z (visitBound L 1*localWidth ν r) (σ*localWidth ν r) (fun i => Γ i a) ∧
  SpacedPair z (visitBound L 1*localWidth ν r) (σ*localWidth ν r) (fun i => Γ i b)

def MatchedChange (ν : ProbabilityMeasure RationalField) (X Y Z : RationalField) (ℓ : ℝ)
    (p z : BraidSpace) (r a b : ℚ) (D₄ M H δ η ε S₀ : ℝ)
    (Γ : Bool → RationalTrajectory) (π₀ : Equiv.Perm Bool) : Prop :=
  PairedChange X Y Z ℓ p z a b r (D₄*localWidth ν r) M (localGauge ν r) Γ π₀ S₀
    (H*localGauge ν r) (δ*(r:ℝ)) (η*localWidth ν r) (ε*localGauge ν r)

theorem familyCenter_cases (p : BraidSpace) (i : Bool) :
    familyCenter p i = 0 ∨ familyCenter p i = p := by
  cases i <;> simp [familyCenter]

end FPP3
