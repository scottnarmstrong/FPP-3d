module

public import FPP3.Slots.CutWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reading earlier records from the current cut
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

variable {Ω ι : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω}
    {N : ℕ} {a b c d H L : ℝ} {μ : Measure Ω}
    {f g : Ω → ℝ} {U V S : Set Ω} {j : Fin N} {i : ι}

/-- Each position has a label naming the cut and a spatial mark.
The past consists of that label together with the observations through its cut. -/
structure CutList (P : Measure Ω) (N : ℕ) (ι : Type*) where
  domain : Set Ω
  meas : MeasurableSet domain
  cut : ι → FreshCut P
  cell : Fin N → ι → Set Ω
  cells : ∀ j i, MeasurableSet (cell j i)
  sub : ∀ j i, cell j i ⊆ domain
  cover : ∀ j x, x ∈ domain → ∃ i, x ∈ cell j i
  unique : ∀ {j i l x}, x ∈ cell j i → x ∈ cell j l → i = l
  ordinal : ∀ {j k i x y}, x ∈ cell j i → y ∈ cell k i → (cut i).keeps x y → j = k
  earlier : ∀ {j k i x y}, j < k → x ∈ cell k i → y ∈ cell k i →
    (cut i).keeps x y → ∃ l, x ∈ cell j l ∧ y ∈ cell j l ∧ (cut l).keeps x y

variable (r : CutList P N ι)

def CutList.saturated (j : Fin N) (S : Set Ω) : Prop :=
  ∀ i, ∀ x ∈ r.cell j i, ∀ y ∈ r.cell j i, (r.cut i).keeps x y → (x ∈ S ↔ y ∈ S)

@[instance_reducible]
def CutList.past (j : Fin N) : MeasurableSpace Ω where
  MeasurableSet' S := MeasurableSet S ∧ r.saturated j S
  measurableSet_empty := ⟨MeasurableSet.empty,fun _ _ _ _ _ _ => Iff.rfl⟩
  measurableSet_compl := fun _ h => ⟨h.1.compl,fun i x hx y hy he =>
    not_congr (h.2 i x hx y hy he)⟩
  measurableSet_iUnion := by
    intro S h
    refine ⟨MeasurableSet.iUnion fun n => (h n).1,?_⟩
    intro i x hx y hy he
    rw [mem_iUnion,mem_iUnion]
    exact exists_congr fun n => (h n).2 i x hx y hy he

theorem CutList.past_le (j : Fin N) : r.past j ≤ mΩ := fun _ h => h.1

theorem CutList.past_mono : Monotone r.past := by
  intro j k hj
  rcases hj.eq_or_lt with h|h
  · exact h ▸ le_rfl
  intro S hs
  refine ⟨hs.1,?_⟩
  intro i x hx y hy he
  obtain ⟨l,hx',hy',he'⟩ := r.earlier h hx hy he
  exact hs.2 l x hx' y hy' he'

theorem CutList.past_cell (j : Fin N) (i : ι) : MeasurableSet[r.past j] (r.cell j i) := by
  refine ⟨r.cells _ _,?_⟩
  intro l x hx y hy _
  constructor
  · intro h
    rwa [← r.unique hx h]
  · intro h
    rwa [← r.unique hy h]

theorem CutList.past_meas {f : Ω → ℝ} (hf : Measurable f)
    (h : ∀ i, ∀ x ∈ r.cell j i, ∀ y ∈ r.cell j i, (r.cut i).keeps x y → f x = f y) :
    Measurable[r.past j] f := by
  intro A hA
  refine ⟨hf hA,?_⟩
  intro i x hx y hy he
  rw [mem_preimage,mem_preimage,h i x hx y hy he]

def CutList.thin {n : ℕ} (e : Fin n → Fin N) (he : StrictMono e) : CutList P n ι where
  domain := r.domain
  meas := r.meas
  cut := r.cut
  cell j := r.cell (e j)
  cells j := r.cells (e j)
  sub j := r.sub (e j)
  cover j := r.cover (e j)
  unique := r.unique
  ordinal := fun h₁ h₂ h₃ => he.injective (r.ordinal h₁ h₂ h₃)
  earlier := fun h => r.earlier (he h)

variable [Fintype ι]

theorem CutList.sum_at {x : Ω} (hx : x ∈ r.cell j i) (f : ι → Ω → ℝ) :
    ∑ k, (r.cell j k).indicator (f k) x = f i x := by
  classical
  rw [Finset.sum_eq_single i, indicator_of_mem hx]
  · intro k _ h
    exact indicator_of_notMem (fun hk => h (r.unique hk hx)) _
  simp

noncomputable def CutList.eval (j : Fin N) (f : Ω → ℝ) (x : Ω) : ℝ :=
  ∑ i, (r.cell j i).indicator ((r.cut i).avg ((r.cell j i).indicator f)) x

theorem CutList.eval_at {x : Ω} (hx : x ∈ r.cell j i) (f : Ω → ℝ) :
    r.eval j f x = (r.cut i).avg ((r.cell j i).indicator f) x :=
  r.sum_at hx (fun l => (r.cut l).avg ((r.cell j l).indicator f))

noncomputable def CutList.density (j : Fin N) := r.eval j (fun _ => 1)

theorem CutList.density_at {x : Ω} (hx : x ∈ r.cell j i) :
    r.density j x = (r.cut i).mass (r.cell j i) x :=
  r.eval_at hx _

end FPP3
