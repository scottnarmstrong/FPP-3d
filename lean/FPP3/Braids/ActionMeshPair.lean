module

public import FPP3.Braids.FactorialMesh
public import FPP3.Braids.LimitPairHit
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exhaustion by factorial meshes with a vanishing budget slack
-/

@[expose] public section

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
variable {p q : ℚ} {w' : RationalTrajectory}
variable {I J : Type*} {l₀ l₁ : I × Bool → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {U : I × Bool → RationalField → RationalTrajectory → Prop}
variable {C : I × Bool → RationalTrajectory → ℝ}

theorem compact_eventually_exists {E : Type*} [TopologicalSpace E] [T2Space E]
    {S : Set E} {A : ℕ → Set E} (hS : IsCompact S)
    (hA : ∀ j, IsClosed (A j)) (hd : Antitone A) :
    ∀ᶠ n in atTop, (∃ x ∈ S, x ∈ A n) ↔ ∃ x ∈ S, ∀ j, x ∈ A j := by
  by_cases h : ∀ n, ∃ x ∈ S, x ∈ A n
  · have hc (j : ℕ) : IsCompact (S ∩ A j) := hS.inter_right (hA j)
    obtain ⟨x,hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun j => S ∩ A j) (fun j => inter_subset_inter Subset.rfl (hd (Nat.le_succ j)))
      (fun j => let ⟨x,h₁,h₂⟩ := h j; ⟨x,h₁,h₂⟩) (hc 0) (fun j => (hc j).isClosed)
    rw [mem_iInter] at hx
    exact Eventually.of_forall fun j => iff_of_true (h j) ⟨x,(hx 0).1,fun j => (hx j).2⟩
  obtain ⟨k,hk⟩ := not_forall.mp h
  filter_upwards [eventually_ge_atTop k] with j hj
  constructor
  · rintro ⟨x,hx,ha⟩
    exact (hk ⟨x,hx,hd hj ha⟩).elim
  · rintro ⟨x,hx,ha⟩
    exact ⟨x,hx,ha j⟩

theorem pathPairHit_eventually [Finite I]
    {V : ℕ → I × Bool → RationalField → RationalTrajectory → Prop}
    (hG : ∀ i, IsCompact (G i)) (hV : ∀ n i X, IsClosed {w | V n i X w})
    (hd : ∀ i X, Antitone (fun n => {w | V n i X w}))
    (he : ∀ i X w, U i X w ↔ ∀ n, V n i X w) (z : RationalField × RationalField) :
    ∀ᶠ n in atTop, z ∈ pathPairHit G (V n) ↔ z ∈ pathPairHit G U := by
  let A (i : I) (n : ℕ) :=
    {w | V n (i,false) z.1 w} ×ˢ {w | V n (i,true) z.2 w}
  have hh (i : I) := compact_eventually_exists (A := A i) (hG i)
    (fun n => (hV n _ _).prod (hV n _ _))
    (fun _ _ h => prod_mono (hd _ _ h) (hd _ _ h))
  filter_upwards [eventually_all.mpr hh] with n hn
  constructor
  · rintro ⟨i,w,hw,h₁,h₂⟩
    obtain ⟨u,hu,hu'⟩ := (hn i).mp ⟨w,hw,h₁,h₂⟩
    exact ⟨i,u,hu,(he _ _ _).mpr (fun j => (hu' j).1),(he _ _ _).mpr (fun j => (hu' j).2)⟩
  · rintro ⟨i,w,hw,h₁,h₂⟩
    exact ⟨i,w,hw,(he _ _ _).mp h₁ n,(he _ _ _).mp h₂ n⟩

def pairBudget (l₀ l₁ : I × Bool → ℚ) (S : I × Bool → Set ℚ)
    (C : I × Bool → RationalTrajectory → ℝ)
    (i : I × Bool) (X : RationalField) (w : RationalTrajectory) : Prop :=
  ActionLe X w (S i) (l₀ i) (l₁ i) (C i w)

theorem pairBudget_closed (l₀ l₁ : I × Bool → ℚ) (S : I × Bool → Set ℚ)
    (hC : ∀ i, Continuous (C i)) (i : I × Bool) :
    IsClosed {z : RationalField × RationalTrajectory | pairBudget l₀ l₁ S C i z.1 z.2} :=
  (actionLe_epigraph_closed (S i) (l₀ i) (l₁ i)).preimage
    (continuous_id.prodMk ((hC i).comp continuous_snd))

theorem pairBudget_path_closed (l₀ l₁ : I × Bool → ℚ) (S : I × Bool → Set ℚ)
    (hC : ∀ i, Continuous (C i)) (i : I × Bool) (X : RationalField) :
    IsClosed {w | pairBudget l₀ l₁ S C i X w} :=
  (pairBudget_closed l₀ l₁ S hC i).preimage (continuous_const.prodMk continuous_id)

theorem pairBudget_hit_closed [Finite I] (hG : ∀ i, IsCompact (G i))
    (l₀ l₁ : I × Bool → ℚ) (hC : ∀ i, Continuous (C i)) :
    IsClosed (pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)) :=
  pathPairHit_closed hG (pairBudget_closed l₀ l₁ _ hC)

theorem factorial_action_iff (hst : s < t) (X : RationalField) (w : RationalTrajectory) (c : ℝ) :
    ActionLe X w (Icc s t) s t c ↔
      ∀ n : ℕ, ActionLe X w (uniformNodes s t (Nat.factorial n)) s t (c + 1 / ((n:ℝ) + 1)) := by
  constructor
  · intro h n L hL
    exact (h L (partition_mono hL (uniformNodes_subset hst (Nat.factorial_pos n)))).trans
      (le_add_of_nonneg_right (by positivity))
  · intro h L hL
    have ht : Tendsto (fun n : ℕ => c + 1 / ((n:ℝ) + 1)) atTop (𝓝 c) := by
      simpa only [add_zero] using tendsto_one_div_add_atTop_nhds_zero_nat.const_add c
    refine ge_of_tendsto ht ?_
    filter_upwards [partition_exhaustion (factorial_mesh_mono s t)
      (factorial_mesh_union hst) hL] with n hn
    exact h n L hn

theorem factorial_pair_budget [Finite I] (hG : ∀ i, IsCompact (G i))
    (hl : ∀ i, l₀ i < l₁ i) (hC : ∀ i, Continuous (C i)) (z : RationalField × RationalField) :
    ∀ᶠ n in atTop, z ∈ pathPairHit G (pairBudget l₀ l₁ (fun i => uniformNodes (l₀ i) (l₁ i) (Nat.factorial n))
      (fun i w => C i w + 1 / ((n:ℝ) + 1))) ↔
      z ∈ pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C) := by
  refine pathPairHit_eventually (V := fun n => pairBudget l₀ l₁ (fun i => uniformNodes (l₀ i) (l₁ i) (Nat.factorial n))
      (fun i w => C i w + 1 / ((n:ℝ) + 1))) hG
    (fun n => pairBudget_path_closed l₀ l₁ _ (fun i => (hC i).add continuous_const))
    ?_ (fun i X w => factorial_action_iff (hl i) X w (C i w)) z
  intro i X n m hnm w hw L hL
  have he : (n:ℝ) + 1 ≤ (m:ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hnm 1
  exact (hw L (partition_mono hL (factorial_mesh_mono _ _ hnm))).trans
    (add_le_add le_rfl (one_div_le_one_div_of_le (by positivity) he))

theorem action_uniform_mesh (hX : RationalComposes X) (hst : s < t) (hN : 0 < N) :
    ActionLe X w (uniformNodes s t N) s t c ↔ meshCost X w (uniformTimes s t N) N ≤ c := by
  have hh := mesh_action (w := w) (N := N) (c := c) hX (uniformTimes_strict hst hN)
  rwa [uniformTimes_zero,uniformTimes_end s t hN] at hh

theorem action_strict_mesh (hst : s < t) (hN : 0 < N)
    (h : ActionLe X w (Icc s t) s t c) (hε : 0 < ε) :
    meshCost X w (uniformTimes s t N) N < c + ε := by
  have hh := actionLe_mono h (uniformNodes_subset hst hN)
  have hp : ActionLe X w (meshNodes (uniformTimes s t N) N)
      (uniformTimes s t N 0) (uniformTimes s t N N) c := by
    rw [uniformTimes_zero,uniformTimes_end s t hN]
    exact hh
  exact (meshCost_of_actionLe (uniformTimes_strict hst hN) hp).trans_lt
    (lt_add_of_pos_right _ hε)

theorem action_strict_pair (hl : ∀ i, l₀ i < l₁ i)
    (G : I → Set (RationalTrajectory × RationalTrajectory))
    (C : I × Bool → RationalTrajectory → ℝ) (n : ℕ) :
    pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C) ⊆ pathPairHit G (pairMeshTest (· < ·) l₀ l₁
      (fun i w => C i w + 1 / ((n:ℝ) + 1)) (Nat.factorial n)) := by
  rintro z ⟨i,w,hw,hx,hy⟩
  exact ⟨i,w,hw,action_strict_mesh (hl _) (Nat.factorial_pos n) hx (by positivity),
    action_strict_mesh (hl _) (Nat.factorial_pos n) hy (by positivity)⟩

theorem action_mesh_pair [Finite I] (hG : ∀ i, IsCompact (G i)) (hl : ∀ i, l₀ i < l₁ i) (hC : ∀ i, Continuous (C i))
    {z : RationalField × RationalField} (hx : RationalComposes z.1) (hy : RationalComposes z.2) :
    ∀ᶠ n : ℕ in atTop, z ∈ pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁
      (fun i w => C i w + 1 / ((n:ℝ) + 1)) (Nat.factorial n)) ↔
      z ∈ pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C) := by
  filter_upwards [factorial_pair_budget hG hl hC z] with n hn
  refine Iff.trans ?_ hn
  constructor
  · rintro ⟨i,w,hw,h₁,h₂⟩
    exact ⟨i,w,hw,(action_uniform_mesh hx (hl _) (Nat.factorial_pos n)).mpr h₁,
      (action_uniform_mesh hy (hl _) (Nat.factorial_pos n)).mpr h₂⟩
  · rintro ⟨i,w,hw,h₁,h₂⟩
    exact ⟨i,w,hw,(action_uniform_mesh hx (hl _) (Nat.factorial_pos n)).mp h₁,
      (action_uniform_mesh hy (hl _) (Nat.factorial_pos n)).mp h₂⟩

end FPP3
