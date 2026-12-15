module

public import FPP3.Braids.AdmissibleTrial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Equivalence of the compact observations and the variational definition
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
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {ι U : Type*} [TopologicalSpace U] {L : Set U}
    {J₁ J₂ : Ω → U → Prop} {J : ι → Ω → U → Prop}
variable {Z₁ : Ω → RationalField} {Z₂ : Ω → BraidSlice}
variable {g₀ : BraidSlice} {z₀ z₁ : PriceTrial}


theorem priceAttained_of_action (hg : GlobalEnvelope X) (hab : a ≤ b)
    (h : TracksIn a b D w) (hc : ActionLe X w (Icc a b) a b H)
    (he : H+g₀ (w a,w b) ≤ r) : priceAttained a b D r X g₀ := by
  let z := (Icc a b).indicator w
  have hh : (Icc a b).EqOn w z := fun _ hl => (indicator_of_mem hl w).symm
  have hz : TracksIn a b D z := fun _ hl => by rw [← hh hl]; exact h _ hl
  obtain ⟨n,hn⟩ := priceBox_exists (action_regularTrack hg hab hc) hz H
  have h₁ := left_mem_Icc.mpr hab
  have h₂ := right_mem_Icc.mpr hab
  refine ⟨n,(z,H),hn,actionLe_eqOn (Subset.refl _) h₁ h₂ hc hh,?_⟩
  change H+g₀ (z a,z b) ≤ r
  rwa [← hh h₁,← hh h₂]

theorem admissibleTrial_near (hg : GlobalEnvelope X) (hab : a ≤ b)
    (h : z₀ ∈ priceBox a b B n) (ha : admissibleTrial a b D τ₀ X g₀ z₀) :
    NearPrice X a b (endpointPrice a b g₀) B D τ₀ z₀.1 := by
  refine ⟨priceBox_position h,_,ha.1,?_⟩
  intro w hw c hc
  by_contra! hh
  unfold endpointPrice at hh
  obtain ⟨r,hr,hr'⟩ := exists_rat_btwn
    (show c+g₀ (w a,w b) < z₀.2 + g₀ (z₀.1 a,z₀.1 b)-τ₀ by linarith)
  have he := (ha.2 r (priceAttained_of_action hg hab hw hc hr.le)).2
  linarith only [he,hr']

theorem nearPrice_witness (hg : GlobalEnvelope X) (hab : a ≤ b)
    (h : NearPrice X a b (endpointPrice a b g₀) B D τ₀ w)
    (hH : ActionLe X w (Icc a b) a b H) :
    ∃ (n : ℕ) (z : PriceTrial), z ∈ priceBox a b B n ∧ z.2 ≤ H ∧
      (Icc a b).EqOn w z.1 ∧ admissibleTrial a b D τ₀ X g₀ z := by
  obtain ⟨hw,c,hc,h⟩ := h
  let z := (Icc a b).indicator w
  have hh : (Icc a b).EqOn w z := fun _ hl => (indicator_of_mem hl w).symm
  have hz : TracksIn a b B z := fun _ hl => by rw [← hh hl]; exact hw _ hl
  obtain ⟨n,hn⟩ := priceBox_exists (action_regularTrack hg hab hc) hz (min c H)
  have h₁ := left_mem_Icc.mpr hab
  have h₂ := right_mem_Icc.mpr hab
  have hp := actionLe_eqOn (Subset.refl _) h₁ h₂
    (show ActionLe X w (Icc a b) a b (min c H) from fun _ hl => le_min (hc _ hl) (hH _ hl)) hh
  refine ⟨n,(z,min c H),hn,min_le_right _ _,hh,hp,?_⟩
  rintro r ⟨m,t,ht,h₃,h₄⟩
  refine ⟨hp,?_⟩
  change min c H + g₀ (z a,z b) ≤ (r:ℝ)+τ₀
  rw [← hh h₁,← hh h₂]
  have hu := h _ (priceBox_position ht) _ h₃
  unfold endpointPrice at hu
  linarith only [min_le_left c H,hu,h₄]

end FPP3
