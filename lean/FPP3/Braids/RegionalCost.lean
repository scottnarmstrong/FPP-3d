module

public import FPP3.Braids.FactorialMesh
public import FPP3.Braids.MeshAction
public import FPP3.Braids.RegionalGrid
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Measurable local approximations to path minima
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

noncomputable def meshMinimum (K : Set RationalTrajectory) (e : ℕ → ℚ)
    (N : ℕ) (X : RationalField) : ℝ :=
  sInf ((fun w => meshCost X w e N) '' K)

theorem meshMinimum_continuous (hK : IsCompact K) (e : ℕ → ℚ) (N : ℕ) :
    Continuous (meshMinimum K e N) :=
  hK.continuous_sInf (f := fun X w => meshCost X w e N) (meshCost_continuous e N)

theorem meshMinimum_dense {D : Set K} (hD : Dense D)
    (e : ℕ → ℚ) (N : ℕ) (X : RationalField) :
    meshMinimum K e N X = ⨅ w : D, meshCost X w.val.val e N := by
  rw [meshMinimum,Set.image_eq_range]
  exact (hD.ciInf' (f := fun w : K => meshCost X w.val e N)
    ((meshCost_continuous e N).comp
      (continuous_const.prodMk continuous_subtype_val))).symm

theorem meshMinimum_attained (hK : IsCompact K) (hne : K.Nonempty)
    (e : ℕ → ℚ) (N : ℕ) (X : RationalField) :
    ∃ w ∈ K, meshMinimum K e N X = meshCost X w e N ∧
      ∀ p ∈ K, meshCost X w e N ≤ meshCost X p e N :=
  hK.exists_sInf_image_eq_and_le (f := fun w => meshCost X w e N) hne
    ((meshCost_continuous e N).comp (continuous_const.prodMk continuous_id)).continuousOn

theorem meshMinimum_le_iff (hK : IsCompact K) (hne : K.Nonempty)
    (e : ℕ → ℚ) (N : ℕ) (X : RationalField) (c : ℝ) :
    meshMinimum K e N X ≤ c ↔ ∃ w ∈ K, meshCost X w e N ≤ c := by
  obtain ⟨w,hw,he,hl⟩ := meshMinimum_attained hK hne e N X
  rw [he]
  exact ⟨fun h => ⟨w,hw,h⟩,fun ⟨p,hp,h⟩ => (hl p hp).trans h⟩

theorem meshMinimum_action (hX : RationalComposes X)
    (hst : s < t) (hK : IsCompact K) (hne : K.Nonempty) (c : ℝ) :
    ∀ᶠ j in atTop,
      meshMinimum K (uniformTimes s t (Nat.factorial j)) (Nat.factorial j) X ≤ c ↔
      X ∈ actionHit K (Icc s t) s t c := by
  filter_upwards [factorial_mesh_action hX hst hK c] with j hj
  exact (meshMinimum_le_iff hK hne _ _ _ _).trans hj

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

theorem regional_minimum (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (S : Set (Pt 2)) (hst : s < t) (hN : 0 < N)
    (hK : K ⊆ pathWindow (Icc s t) E B H) :
    ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] g ∧
      ∀ ω, GridClearance L M j S E B H s t N (convolutionDensity f σ ω) →
        g ω = meshMinimum K (uniformTimes s t N) N (recordRational hf hσ hb L M j ω) := by
  obtain ⟨D,hDc,hDd⟩ := TopologicalSpace.exists_countable_dense K
  let : Countable D := hDc.to_subtype
  choose g hg he using fun w : D => regional_mesh hf hσ ha hb L M j S hst hN
    (hK w.val.property)
  refine ⟨fun ω => ⨅ w, g w ω,?_,?_⟩
  · let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact Measurable.iInf hg
  · intro ω hω
    rw [meshMinimum_dense hDd]
    exact iInf_congr fun w => he w ω hω

theorem regional_cost (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hst : s < t)
    (hK : K ⊆ pathWindow (Icc s t) E B H) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      ∃ g : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo (spatialRegion (recordWidth M j (L j)) δ E)] g ∧
        μ.real {ω | g ω ≠ meshMinimum K (uniformTimes s t N) N (recordRational hf hσ hb L M j ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨D,hD,hh⟩ := regional_grid_bound hμ hrad hf hσ ha hb hX h hH hδ B hst
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop D
  filter_upwards [hh,eventually_gt_atTop 0,ht.eventually (ge_mem_nhds hε)] with N hN hN' hne
  filter_upwards [hN] with j hj
  obtain ⟨g,hg,he⟩ := regional_minimum hf hσ ha hb L M j
    (spatialRegion (recordWidth M j (L j)) δ E) hst hN' hK
  refine ⟨g,hg,(measureReal_mono ?_).trans ((hj E).trans hne)⟩
  exact fun ω hω h' => hω (he ω h')

end FPP3
