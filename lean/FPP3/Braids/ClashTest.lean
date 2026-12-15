module

public import FPP3.Braids.AffineTail
public import FPP3.Braids.CutLaw
public import FPP3.Braids.BandInfo
public import FPP3.Braids.PriceSeparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A time-observable test for disjoint paths that stay close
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


def clashTest (a b : ℚ) (B D δ : ℝ) : Set RationalField :=
  ⋃ n : ℕ, {X | ∃ z ∈ cloneWindow (matchedTracks a b B δ 0) a b a b n,
    ActionLe X z.1 (Icc a b) a b D ∧ ActionLe X z.2 (Icc a b) a b D}

theorem clashTest_measurable (a b : ℚ) (B D δ : ℝ) : MeasurableSet (clashTest a b B D δ) := by
  refine MeasurableSet.iUnion fun n => IsClosed.measurableSet ?_
  refine closed_witness (cloneWindow_compact (matchedTracks_closed a b B δ 0) a b a b n) ?_
  exact ((actionLe_closed _ _ _ _).preimage
    (continuous_fst.prodMk (continuous_fst.comp continuous_snd))).inter
    ((actionLe_closed _ _ _ _).preimage
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))

theorem clashTest_observed (a b : ℚ) (B D δ : ℝ) :
    MeasurableSet[bandInfo a b] (clashTest a b B D δ) := by
  refine ⟨clashTest a b B D δ,clashTest_measurable _ _ _ _ _,?_⟩
  ext X
  simp only [clashTest,mem_preimage,mem_iUnion,mem_ofPred_eq,exact_restriction]

theorem clashTest_subset (a b : ℚ) (B D δ : ℝ) :
    clashTest a b B D δ ⊆ affineClash a b B D δ := by
  intro X hx
  obtain ⟨n,z,hz,h₁,h₂⟩ := mem_iUnion.mp hx
  obtain ⟨_,⟨hw,hw',hd⟩,hg⟩ := hz
  refine ⟨z.1,z.2,hw,hw',?_,hg.disjoint (by positivity),h₁,h₂⟩
  intro ε he
  refine ⟨0,0,fun l hl => ?_⟩
  simpa only [affineTrack,smul_zero,zero_add,Pi.zero_apply] using (hd l hl).trans he.le

theorem mem_clashTest (hX : GlobalEnvelope X) (hab : a < b)
    (hw : TracksIn a b B w) (hw' : TracksIn a b B w')
    (h₁ : ActionLe X w (Icc a b) a b D) (h₂ : ActionLe X w' (Icc a b) a b D)
    (hd : Disjoint (trackGraph a b w) (trackGraph a b w'))
    (he : ∀ l ∈ Icc a b, dist (w l) (w' l) ≤ δ) :
    X ∈ clashTest a b B D δ := by
  obtain ⟨η,hη,hg⟩ := disjoint_graph_gap hab.le hab.le hw hw' hd
  obtain ⟨_,_,u,hu,hu',hu''⟩ := compact_action_witness hX hab h₁
  obtain ⟨_,_,v,hv,hv',hv''⟩ := compact_action_witness hX hab h₂
  have hh : (u,v) ∈ matchedTracks a b B δ 0 := by
    refine ⟨hw.eqOn hu',hw'.eqOn hv',?_⟩
    intro l hl
    simpa only [Pi.zero_apply,sub_zero,← hu' hl,← hv' hl,← dist_eq_norm] using he l hl
  obtain ⟨n,hn⟩ := (cloneWindow_exhaustion hu hv hh hη (hg.eqOn hu' hv')).exists
  exact mem_iUnion.mpr ⟨n,(u,v),hn,hu'',hv''⟩

end FPP3
