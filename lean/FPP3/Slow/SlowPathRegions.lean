module

public import FPP3.Slow.SlowField
public import FPP3.Slow.SlowRecords
public import FPP3.Slow.SlowSpaceTime
public import FPP3.Slow.SlowSpatialRegion
public import FPP3.Braids.SpaceTimeMesh
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Disjoint regions along a pair of graphs
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {a b c d B H δ ε D : ℝ} {j k N : ℕ} {L : ℕ → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
variable {S : Set (Pt 2)} {ρ : Pt 2 → ℝ} {E : Set BraidSpace}
variable {l m n s t u : ℚ} {w : RationalTrajectory} {K : Set RationalTrajectory}
variable {X : RationalField} {e : ℕ → ℚ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {E₁ E₂ : Set BraidSpace} {A : Set RationalField}
attribute [local instance] rational_second_countable rational_borel_space
variable {p q : ℚ} {w' : RationalTrajectory}

def slowPathRegion (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (δ : ℝ)
    (s t : ℚ) (w : RationalTrajectory) : Set (Pt 2) :=
  {z | ∃ l ∈ Icc s t, z ∈ spaceTimeBox (L j) (slowWidth M j (L j)) δ l (w l)}

def SlowMeshBoxClearance (L : ℕ → ℝ) (M : SlowParameters) (j : ℕ) (δ B H : ℝ)
    (s t : ℚ) (N : ℕ) (ρ : Pt 2 → ℝ) : Prop :=
  ∀ k < N, SlowBoxClearance L M j δ B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) ρ

theorem slow_pathRegion_disjoint (h : SlowEnvelope μ (axialError f σ) M L) (hδ : 0 < δ) :
    ∀ᶠ j in atTop, ∀ s t p q w w', GraphSeparated δ s t p q w w' →
      Disjoint (slowPathRegion L M j δ s t w) (slowPathRegion L M j δ p q w') := by
  have ht := Tendsto.const_mul_atTop hδ (tendsto_slow_length h)
  have hw := Tendsto.const_mul_atTop hδ (tendsto_slow_width h)
  filter_upwards [ht.eventually (eventually_ge_atTop 2),hw.eventually (eventually_ge_atTop 2)]
    with j hj hj'
  intro s t p q w w' hs
  rw [Set.disjoint_left]
  rintro z ⟨l,hl,hz⟩ ⟨m,hm,hz'⟩
  have hL := slow_length_pos h j
  exact disjoint_left.mp (spaceTimeBox_disjoint hL hj (slowWidth_pos h.1 j hL) hj'
    (hs _ hl _ hm)) hz hz'

theorem SlowMeshBoxClearance.path (h : SlowMeshBoxClearance L M j δ B H s t N ρ)
    (hw : w ∈ pathWindow (Icc s t) E B H) (hst : s < t) (hk : k < N) :
    PriceClearance (slowPathRegion L M j δ s t w) ρ
      (slowPoint L M j (uniformTimes s t N k) (w (uniformTimes s t N k)))
      (slowPoint L M j (uniformTimes s t N (k+1)) (w (uniformTimes s t N (k+1)))) := by
  have hN := Nat.zero_lt_of_lt hk
  have hl := uniformTimes_mem hst hN hk.le
  have hr := uniformTimes_mem hst hN hk
  have he := pathWindow_modulus hw hl hr (uniformTimes_strict hst hN (Nat.lt_succ_self _))
  rw [uniformTimes_real_step] at he
  intro z hz y hy
  exact ⟨_,hl,h k hk _ _ (pathWindow_norm hw _) he z hz hy⟩

theorem slow_box_grid_bound (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hH : 0 ≤ H) (hδ : 0 < δ) (B : ℝ) (hst : s < t) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop,
      μ.real {ω | ¬ SlowMeshBoxClearance L M j δ B H s t N (convolutionDensity f σ ω)} ≤ ε := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  have ht : 0 < (t:ℝ)-(s:ℝ) := sub_pos.mpr (by exact_mod_cast hst)
  obtain ⟨D,hD,hh⟩ := slow_box_step_bound hμ hrad hf hσ ha hb hX h hH hδ B ht
  have hd := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop D
  filter_upwards [hh,eventually_gt_atTop 0,hd.eventually (ge_mem_nhds hε)] with N hN hn he
  filter_upwards [hN] with j hj
  let A (k : ℕ) := {ω | ¬ SlowBoxClearance L M j δ B H (((t:ℝ)-(s:ℝ))/N)
    (uniformTimes s t N k) (uniformTimes s t N (k+1)) (convolutionDensity f σ ω)}
  refine le_trans ?_ he
  refine (finite_failure_union (P := μ) (A := fun k : Fin N => A k) ?_
    (fun k => hj _ _ (uniformTimes_real_step s t N k))).trans_eq ?_
  · intro ω hω
    by_contra hu
    apply hω
    intro k hk
    by_contra hn
    exact hu (mem_iUnion.mpr ⟨⟨k,hk⟩,hn⟩)
  · have hN' : (0:ℝ) < N := by exact_mod_cast hn
    rw [Fintype.card_fin]
    field_simp

end FPP3
