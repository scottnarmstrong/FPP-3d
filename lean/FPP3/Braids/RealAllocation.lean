module

public import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Combinatorics.Hall.Finite
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.Order.AbsoluteValue.Basic
public import Mathlib.Data.Rat.Floor
public import Mathlib.Topology.Sequences
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weighted Hall matching via rounded capacities and compactness
-/

public section

open Finset Filter Function
open scoped ENNReal Topology

namespace FPP3

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    {N : I → Finset J} {p : I → ℕ} {q : J → ℕ}

omit [Fintype I] [Fintype J] in
theorem copy_hall (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j)
    (T : Finset (Σ i, Fin (p i))) :
    T.card ≤ (T.biUnion (fun x => (N x.1).sigma (fun j => (univ : Finset (Fin (q j)))))).card := by
  let S := T.image Sigma.fst
  have ht : T ⊆ S.sigma (fun i => (univ : Finset (Fin (p i)))) :=
    fun x hx => mem_sigma.mpr ⟨mem_image_of_mem _ hx,mem_univ _⟩
  have hu : (S.biUnion N).sigma (fun j => (univ : Finset (Fin (q j)))) ⊆
      T.biUnion (fun x => (N x.1).sigma (fun j => (univ : Finset (Fin (q j))))) := by
    intro y hy
    obtain ⟨h₁,h₂⟩ := mem_sigma.mp hy
    obtain ⟨i,hi,h'⟩ := mem_biUnion.mp h₁
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hi
    exact mem_biUnion.mpr ⟨x,hx,mem_sigma.mpr ⟨h',h₂⟩⟩
  refine (card_le_card ht).trans (le_trans ?_ (card_le_card hu))
  simpa only [card_sigma,card_univ,Fintype.card_fin] using h S

omit [Fintype J] in
theorem copy_injection (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j) :
    ∃ f : (Σ i, Fin (p i)) → (Σ j, Fin (q j)), Injective f ∧ ∀ x, (f x).1 ∈ N x.1 := by
  obtain ⟨f,hf,hs⟩ :=
    (Finset.all_card_le_biUnion_card_iff_existsInjective'
      (fun x : Σ i, Fin (p i) => (N x.1).sigma (fun j => (univ : Finset (Fin (q j)))))).mp
      (copy_hall h)
  exact ⟨f,hf,fun x => (mem_sigma.mp (hs x)).1⟩

theorem integer_allocation (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j) :
    ∃ T : I → J → ℕ, (∀ i, ∑ j, T i j = p i) ∧ (∀ j, ∑ i, T i j ≤ q j) ∧
      ∀ i j, j ∉ N i → T i j = 0 := by
  obtain ⟨f,hf,hs⟩ := copy_injection h
  let D := fun (i : I) (j : J) => univ.filter (fun k : Fin (p i) => (f ⟨i,k⟩).1 = j)
  refine ⟨fun i j => (D i j).card,?_,?_,?_⟩
  · intro i
    simpa [D] using sum_card_fiberwise_eq_card_filter (univ : Finset (Fin (p i))) univ
      (fun k => (f ⟨i,k⟩).1)
  · intro j
    let A := univ.sigma (fun i => D i j)
    let B := ({j} : Finset J).sigma (fun j => (univ : Finset (Fin (q j))))
    have he : A.image f ⊆ B := by
      intro y hy
      obtain ⟨x,hx,rfl⟩ := mem_image.mp hy
      exact mem_sigma.mpr ⟨mem_singleton.mpr (mem_filter.mp (mem_sigma.mp hx).2).2,mem_univ _⟩
    have hh := card_le_card he
    rw [card_image_of_injective _ hf] at hh
    simpa only [A,B,card_sigma,sum_singleton,card_univ,Fintype.card_fin] using hh
  · intro i j hj
    apply card_eq_zero.mpr
    apply eq_empty_of_forall_notMem
    intro k hk
    exact hj ((mem_filter.mp hk).2 ▸ hs ⟨i,k⟩)

end FPP3

open Finset Filter Function
open scoped ENNReal Topology

namespace FPP3

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    {N : I → Finset J} {p : I → ℝ} {q : J → ℝ} {r : ℝ}

omit [Fintype I] [Fintype J] [DecidableEq I] in
theorem rounded_hall (hp : ∀ i, 0 ≤ p i)
    (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j) (hr : 0 < r)
    (S : Finset I) : ∑ i ∈ S, ⌊r * p i⌋₊ ≤ ∑ j ∈ S.biUnion N, ⌈r * q j⌉₊ := by
  have he := mul_le_mul_of_nonneg_left (h S) hr.le
  rw [Finset.mul_sum,Finset.mul_sum] at he
  have ht := (sum_le_sum (s := S) (fun i _ =>
    Nat.floor_le (mul_nonneg hr.le (hp i)))).trans (he.trans
      (sum_le_sum (fun j _ => Nat.le_ceil (r * q j))))
  exact_mod_cast ht

theorem rounded_allocation (hp : ∀ i, 0 ≤ p i) (hq : ∀ j, 0 ≤ q j)
    (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j) (hr : 0 < r) :
    ∃ T : I → J → ℝ, (∀ i j, 0 ≤ T i j) ∧
      (∀ i, p i - 1 / r ≤ ∑ j, T i j ∧ ∑ j, T i j ≤ p i) ∧
      (∀ j, ∑ i, T i j ≤ q j + 1 / r) ∧ (∀ i j, j ∉ N i → T i j = 0) := by
  obtain ⟨D,hd,hd',hz⟩ := integer_allocation (N := N)
    (p := fun i => ⌊r * p i⌋₊) (q := fun j => ⌈r * q j⌉₊) (rounded_hall hp h hr)
  refine ⟨fun i j => (D i j:ℝ) / r,fun i j => by positivity,?_,?_,?_⟩
  · intro i
    change p i - 1 / r ≤ ∑ j, (D i j:ℝ) / r ∧ ∑ j, (D i j:ℝ) / r ≤ p i
    rw [← Finset.sum_div,← Nat.cast_sum,hd]
    constructor
    · rw [le_div_iff₀ hr,sub_mul,div_mul_cancel₀ _ hr.ne']
      linarith only [Nat.lt_floor_add_one (r * p i)]
    · rw [div_le_iff₀ hr,mul_comm (p i)]
      exact Nat.floor_le (mul_nonneg hr.le (hp i))
  · intro j
    change ∑ i, (D i j:ℝ) / r ≤ q j + 1 / r
    rw [← Finset.sum_div,← Nat.cast_sum,div_le_iff₀ hr,add_mul,div_mul_cancel₀ _ hr.ne']
    have hh := Nat.cast_le (α := ℝ) |>.mpr (hd' j)
    rw [mul_comm (q j)]
    exact hh.trans (Nat.ceil_lt_add_one (mul_nonneg hr.le (hq j))).le
  · intro i j hj
    change (D i j:ℝ) / r = 0
    rw [hz i j hj,Nat.cast_zero,zero_div]

end FPP3

open Finset Filter Function Topology
open scoped ENNReal Topology

namespace FPP3

variable {I J : Type*} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    {N : I → Finset J} {p : I → ℝ} {q : J → ℝ} {r : ℝ}

theorem real_allocation (hp : ∀ i, 0 ≤ p i) (hq : ∀ j, 0 ≤ q j)
    (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j) :
    ∃ T : I → J → ℝ, (∀ i j, 0 ≤ T i j) ∧ (∀ i, ∑ j, T i j = p i) ∧
      (∀ j, ∑ i, T i j ≤ q j) ∧ (∀ i j, j ∉ N i → T i j = 0) := by
  choose T ht hr hc hz using fun n : ℕ => rounded_allocation hp hq h
    (by positivity : 0 < (n:ℝ) + 1)
  let K := fun i : I => Set.pi Set.univ (fun _ : J => Set.Icc 0 (p i))
  have hk (i : I) : IsCompact (K i) := isCompact_univ_pi (fun j => isCompact_Icc)
  have he (n : ℕ) : T n ∈ Set.pi Set.univ K := by
    intro i _ j _
    exact ⟨ht n i j,(single_le_sum (f := T n i) (fun k _ => ht n i k)
      (mem_univ j)).trans (hr n i).2⟩
  obtain ⟨U,hu,l,hl,hlim⟩ := (isCompact_univ_pi hk).isSeqCompact he
  have hh (i : I) (j : J) : Tendsto (fun n => T (l n) i j) atTop (𝓝 (U i j)) :=
    tendsto_pi_nhds.mp (tendsto_pi_nhds.mp hlim i) j
  have hd : Tendsto (fun n => 1 / ((l n:ℝ) + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.comp hl.tendsto_atTop
  refine ⟨U,fun i j => (hu i (Set.mem_univ _) j (Set.mem_univ _)).1,?_,?_,?_⟩
  · intro i
    have hr' := tendsto_finsetSum univ (fun j _ => hh i j)
    have h₁ := le_of_tendsto hr' (Eventually.of_forall (fun n => (hr (l n) i).2))
    have h₂ := le_of_tendsto_of_tendsto (hd.const_sub (p i)) hr'
      (Eventually.of_forall (fun n => (hr (l n) i).1))
    rw [sub_zero] at h₂
    exact h₁.antisymm h₂
  · intro j
    have hc' := tendsto_finsetSum univ (fun i _ => hh i j)
    have h₁ := le_of_tendsto_of_tendsto hc' (hd.const_add (q j))
      (Eventually.of_forall (fun n => hc (l n) j))
    rwa [add_zero] at h₁
  · intro i j hj
    exact tendsto_nhds_unique (hh i j)
      (tendsto_const_nhds.congr' (Eventually.of_forall (fun n => (hz (l n) i j hj).symm)))

theorem balanced_allocation (hp : ∀ i, 0 ≤ p i) (hq : ∀ j, 0 ≤ q j)
    (h : ∀ S : Finset I, ∑ i ∈ S, p i ≤ ∑ j ∈ S.biUnion N, q j)
    (he : ∑ i, p i = ∑ j, q j) :
    ∃ T : I → J → ℝ, (∀ i j, 0 ≤ T i j) ∧ (∀ i, ∑ j, T i j = p i) ∧
      (∀ j, ∑ i, T i j = q j) ∧ (∀ i j, j ∉ N i → T i j = 0) := by
  obtain ⟨T,ht,hr,hc,hz⟩ := real_allocation hp hq h
  refine ⟨T,ht,hr,?_,hz⟩
  intro j
  refine (hc j).eq_or_lt.resolve_right fun hj => ?_
  have hlt := sum_lt_sum (s := univ) (fun k _ => hc k) ⟨j,mem_univ _,hj⟩
  rw [sum_comm] at hlt
  simp only [hr] at hlt
  exact hlt.ne he

end FPP3
