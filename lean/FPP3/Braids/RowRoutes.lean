module

public import FPP3.Braids.RouteWindows
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Routes with a strict total price and a closed endpoint condition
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
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}

def rowRoute (τ : ℕ → ℚ) (E : Set BraidSpace) (L : Set BraidPair)
    (D : ℝ) (F : Fin N → RationalField) : Prop :=
  ∃ (w : ℕ → BraidSpace) (c : Fin N → ℝ), (∀ j, w j ∈ E) ∧ (w 0,w N) ∈ L ∧
    ∑ i, c i < D ∧ ∀ i, F i ∈ confinedCrossing E (τ i.val) (τ (i.val+1))
      (w i.val) (w (i.val+1)) (c i)

theorem rational_slack (h : ∑ i, D₀ i < D) :
    ∃ c : Fin N → ℚ, (∑ i, (c i : ℝ)) < D ∧ ∀ i, D₀ i ≤ c i := by
  let δ := (D - ∑ i, D₀ i) / ((N:ℝ)+1)
  have hδ : 0 < δ := div_pos (sub_pos.mpr h) (by positivity)
  have he : ((N:ℝ)+1)*δ = D - ∑ i, D₀ i := mul_div_cancel₀ _ (by positivity)
  choose c hc hc' using fun i => exists_rat_btwn (lt_add_of_pos_right (D₀ i) hδ)
  refine ⟨c,?_,fun i => (hc i).le⟩
  refine lt_of_le_of_lt (Finset.sum_le_sum (s := Finset.univ) (fun i _ => (hc' i).le)) ?_
  rw [Finset.sum_add_distrib,Finset.sum_const,nsmul_eq_mul,Finset.card_univ,Fintype.card_fin]
  linarith

omit [MeasurableSpace Ω] in
theorem rowRoute_iff (Y₀ : Fin N → Ω → RationalField) (ω : Ω) :
    rowRoute τ E L D (fun i => Y₀ i ω) ↔
      ∃ (c : Fin N → ℚ) (J : Fin N → ℕ), (∑ i, (c i : ℝ)) < D ∧
        ω ∈ windowRoutes τ E L J (fun i => c i) Y₀ := by
  constructor
  · rintro ⟨w,d,hw,hl,hd,h⟩
    obtain ⟨c,hc,hc'⟩ := rational_slack hd
    choose J hJ using fun i => mem_iUnion.mp (show Y₀ i ω ∈
      windowHit E (confinedPaths E (τ i.val) (τ (i.val+1)) (w i.val) (w (i.val+1)))
        (τ i.val) (τ (i.val+1)) (d i) from h i)
    choose v hv ha using hJ
    exact ⟨c,J,hc,(w,v),⟨⟨fun i _ => hw i,fun i _ => (hv i).2⟩,hl,
      fun i => ⟨(hv i).1.1,(hv i).1.2.1⟩⟩,fun i => actionLe_relax (hc' i) (ha i)⟩
  rintro ⟨c,J,hc,z,hz,h⟩
  refine ⟨z.1,fun i => c i,fun i => hz.1.1 i (mem_univ i),hz.2.1,hc,?_⟩
  intro i
  have hw := hz.1.2 i (mem_univ i)
  exact mem_iUnion.mpr ⟨J i,z.2 i,⟨⟨(hz.2.2 i).1,(hz.2.2 i).2,hw.2.1⟩,hw⟩,h i⟩

end FPP3
