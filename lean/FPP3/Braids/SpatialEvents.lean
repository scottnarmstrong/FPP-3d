module

public import FPP3.Braids.ActionHit
public import FPP3.Braids.LocalTests
public import FPP3.Braids.LocalThreshold
public import FPP3.Braids.PathWindow
public import FPP3.Braids.ProbabilitySubsequence
public import FPP3.Braids.RegionalCost
public import FPP3.Braids.ShiftSamples
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Spatial data from compact families of rational paths
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Ξ]
variable {P : Measure Ω} {Q : Measure Ξ}
variable {f g h k : Ω → ℝ} {E F : Set Ω} {a b c d ε : ℝ}
variable {T : ℕ → Ω → Ξ} {M M₁ M₂ : ℕ → MeasurableSpace Ω}
variable {A B : Set Ξ} {F₁ F₂ : Ξ → ℝ}

theorem unitWeakLimit_of_probabilityLaw [TopologicalSpace Ξ] [BorelSpace Ξ]
    [IsProbabilityMeasure P] {ν : ProbabilityMeasure Ξ} (hT : ∀ j, Measurable (T j))
    (h : Tendsto (fun j => probabilityLaw P (T j) (hT j)) atTop (𝓝 ν)) :
    UnitWeakLimit P T (ν : Measure Ξ) := by
  refine ⟨hT,?_⟩
  intro F₁ hf hh
  let V := BoundedContinuousFunction.ofNormedAddCommGroup F₁ hf 1 hh.norm
  have ht := ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp h V
  exact ht.congr (fun j => integral_map (hT j).aemeasurable hf.measurable.aestronglyMeasurable)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}

def spatialEvents (E : Set BraidSpace) : Set (Set RationalField) :=
  {A | ∃ (s t : ℚ) (B H c : ℝ) (K : Set RationalTrajectory),
      s < t ∧ 0 ≤ H ∧ IsCompact K ∧ K ⊆ pathWindow (Icc s t) E B H ∧
        A = actionHit K (Icc s t) s t c}

@[instance_reducible]
def spatialActionInfo (E : Set BraidSpace) : MeasurableSpace RationalField :=
  MeasurableSpace.generateFrom (spatialEvents E)

theorem spatialEvents_measurable {A : Set RationalField} (h : A ∈ spatialEvents E) :
    MeasurableSet A := by
  obtain ⟨s,t,B,H,c,K,_,_,hK,_,rfl⟩ := h
  exact actionHit_measurable hK _ _ _ _

theorem spatialActionInfo_le (E : Set BraidSpace) :
    spatialActionInfo E ≤ inferInstanceAs (MeasurableSpace RationalField) :=
  MeasurableSpace.generateFrom_le (fun _ h => spatialEvents_measurable h)

theorem spatialActionInfo_mono {E' : Set BraidSpace} (h : E ⊆ E') :
    spatialActionInfo E ≤ spatialActionInfo E' := by
  apply MeasurableSpace.generateFrom_mono
  rintro A ⟨s,t,B,H,c,K,hst,hH,hK,hs,he⟩
  refine ⟨s,t,B,H,c,K,hst,hH,hK,?_,he⟩
  intro w hw
  obtain ⟨hn,hp,hm⟩ := hs hw
  exact ⟨hn,fun k hk => h (hp k hk),hm⟩

theorem actionHit_spatial (hst : s < t) (hH : 0 ≤ H) (hc : IsCompact K)
    (hK : K ⊆ pathWindow (Icc s t) E B H) (c : ℝ) :
    MeasurableSet[spatialActionInfo E] (actionHit K (Icc s t) s t c) :=
  MeasurableSpace.measurableSet_generateFrom
    (show actionHit K (Icc s t) s t c ∈ spatialEvents E from ⟨s,t,B,H,c,K,hst,hH,hc,hK,rfl⟩)

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space

theorem local_mesh_event (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hcomp : ∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X)
    (hδ : 0 < δ) (hst : s < t) (hH : 0 ≤ H) (hc : IsCompact K)
    (hK : K ⊆ pathWindow (Icc s t) E B H) (c : ℝ) :
    LocalEvent μ (fun j => recordRational hf hσ hb L M (φ j))
      (fun j => regionInfo (spatialRegion (recordWidth M (φ j) (L (φ j))) δ E))
      (ν : Measure RationalField) (actionHit K (Icc s t) s t c) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  rcases K.eq_empty_or_nonempty with h₀ | hne
  · have hh : actionHit K (Icc s t) s t c = ∅ := by
      ext X
      simp [actionHit,h₀]
    rw [hh]
    exact LocalEvent.empty _ _ _ _
  let G := fun n => meshMinimum K (uniformTimes s t (Nat.factorial n)) (Nat.factorial n)
  refine local_threshold (G := G) (c := c) (actionHit_measurable hc _ _ _ _)
    (fun n => meshMinimum_continuous hc _ _) ?_ ?_
  · exact hcomp.mono fun _ hx => meshMinimum_action hx hst hc hne c
  · intro ε hε
    have hh := regional_cost hμ hrad hf hσ ha hb hX h hH hδ hst hK hε
    exact (factorial_tendsto_atTop.eventually hh).mono
      (fun _ hn => hφ.tendsto_atTop.eventually hn)

end FPP3
