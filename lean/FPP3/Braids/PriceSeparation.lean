module

public import FPP3.Braids.PricePair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countable point and graph separation tests for stability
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
variable {C₀ : Set (RationalTrajectory × RationalTrajectory)}


theorem RationalGraphGap.disjoint (h : RationalGraphGap a b c d δ w w') (hδ : 0 < δ) :
    Disjoint (trackGraph a b w) (trackGraph c d w') := by
  have he (l : ℚ) (hl : l ∈ Icc a b) :
      trackGraph c d w' ⊆ {p | δ ≤ dist ((l:ℝ),w l) p} := by
    refine closure_minimal ?_ (isClosed_le continuous_const (continuous_const.dist continuous_id))
    rintro _ ⟨m,hm,rfl⟩
    change δ ≤ dist ((l:ℝ),w l) ((m:ℝ),w' m)
    rw [Prod.dist_eq,Real.dist_eq]
    exact h l hl m hm
  refine disjoint_left.mpr ?_
  intro p hp hp'
  have hu : trackGraph a b w ⊆ {q | δ ≤ dist q p} := by
    refine closure_minimal ?_ (isClosed_le continuous_const (continuous_id.dist continuous_const))
    rintro _ ⟨l,hl,rfl⟩
    exact he _ hl hp'
  have hh : δ ≤ dist p p := hu hp
  rw [dist_self] at hh
  exact hδ.not_ge hh

def pointApart (l : ℚ) (δ : ℝ) : Set (RationalTrajectory × RationalTrajectory) :=
  {z | δ ≤ dist (z.1 l) (z.2 l)}

theorem pointApart_closed (l : ℚ) (δ : ℝ) : IsClosed (pointApart l δ) :=
  isClosed_le continuous_const (((continuous_apply l).comp continuous_fst).dist
    ((continuous_apply l).comp continuous_snd))

theorem pointApart_iff (hg : GlobalEnvelope X) (hab : a ≤ b) (hl : l ∈ Icc a b) :
    pricePair a b B D H τ₀ (pointApart l δ) X g₀ ↔
      ∃ w w', NearPrice X a b (endpointPrice a b g₀) B D τ₀ w ∧
      NearPrice X a b (endpointPrice a b g₀) B D τ₀ w' ∧
      ActionLe X w (Icc a b) a b H ∧ ActionLe X w' (Icc a b) a b H ∧
        δ ≤ dist (w l) (w' l) := by
  apply pricePair_iff hg hab
  intro w z w' z' hw hz h
  change δ ≤ dist (w' l) (z' l)
  rw [← hw hl,← hz hl]
  exact h

theorem graphApart_iff (hg : GlobalEnvelope X) (hab : a ≤ b)
    (hc : a ≤ c) (hd : d ≤ b) :
    pricePair a b B D H τ₀
      {z | RationalGraphGap c d c d γ z.1 z.2} X g₀ ↔
      ∃ w w', NearPrice X a b (endpointPrice a b g₀) B D τ₀ w ∧
      NearPrice X a b (endpointPrice a b g₀) B D τ₀ w' ∧
      ActionLe X w (Icc a b) a b H ∧ ActionLe X w' (Icc a b) a b H ∧
        RationalGraphGap c d c d γ w w' := by
  apply pricePair_iff hg hab
  intro w z w' z' hw hz h
  have he := Icc_subset_Icc hc hd
  exact RationalGraphGap.eqOn h (hw.mono he) (hz.mono he)

end FPP3
