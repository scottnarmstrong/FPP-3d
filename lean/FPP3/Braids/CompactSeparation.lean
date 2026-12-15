module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Monotone separation in a product of real lines
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J : Type*} {x y : ι → ℝ} {K L : Set (ι → ℝ)}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A : Set Ω} {G : Ω → ι → ℝ} {ε : ℝ}

abbrev LowerBox (ι : Type*) := Finset (ι × ℝ)

def lowerBoxEvent (B : LowerBox ι) : Set (ι → ℝ) :=
  {x | ∀ p ∈ B, x p.1 < p.2}

def lowerBoxExclusion (B : LowerBox ι) : Set (ι → ℝ) :=
  {x | ∃ p ∈ B, p.2 < x p.1}

theorem lowerBoxEvent_open (B : LowerBox ι) : IsOpen (lowerBoxEvent B) := by
  have he : lowerBoxEvent B = ⋂ p ∈ B, {x : ι → ℝ | x p.1 < p.2} := by
    ext x
    simp [lowerBoxEvent]
  rw [he]
  exact isOpen_biInter_finset (fun p _ => isOpen_lt (continuous_apply p.1) continuous_const)

theorem lowerBoxExclusion_open (B : LowerBox ι) : IsOpen (lowerBoxExclusion B) := by
  have he : lowerBoxExclusion B = ⋃ p ∈ B, {x : ι → ℝ | p.2 < x p.1} := by
    ext x
    simp [lowerBoxExclusion]
  rw [he]
  exact isOpen_iUnion fun p => isOpen_iUnion fun _ =>
    isOpen_lt continuous_const (continuous_apply p.1)

theorem lowerBoxEvent_lower (B : LowerBox ι) : IsLowerSet (lowerBoxEvent B) :=
  fun _ _ hxy hy p hp => (hxy p.1).trans_lt (hy p hp)

theorem lowerBoxExclusion_notMem {B : LowerBox ι} (h : x ∈ lowerBoxExclusion B) :
    x ∉ lowerBoxEvent B := by
  obtain ⟨p,hp,hx⟩ := h
  exact fun h' => hx.not_ge (h' p hp).le

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J : Type*} {x y : ι → ℝ} {K L : Set (ι → ℝ)}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A : Set Ω} {G : Ω → ι → ℝ} {ε : ℝ}

abbrev LowerCylinder (ι : Type*) := Finset (LowerBox ι)

def cylinderPass (F : LowerCylinder ι) : Set (ι → ℝ) :=
  {x | ∃ B ∈ F, x ∈ lowerBoxEvent B}

def cylinderReject (F : LowerCylinder ι) : Set (ι → ℝ) :=
  {x | ∀ B ∈ F, x ∈ lowerBoxExclusion B}

theorem cylinderPass_open (F : LowerCylinder ι) : IsOpen (cylinderPass F) := by
  have he : cylinderPass F = ⋃ B ∈ F, lowerBoxEvent B := by
    ext x
    simp [cylinderPass]
  rw [he]
  exact isOpen_iUnion fun B => isOpen_iUnion fun _ => lowerBoxEvent_open B

theorem cylinderReject_open (F : LowerCylinder ι) : IsOpen (cylinderReject F) := by
  have he : cylinderReject F = ⋂ B ∈ F, lowerBoxExclusion B := by
    ext x
    simp [cylinderReject]
  rw [he]
  exact isOpen_biInter_finset (fun B _ => lowerBoxExclusion_open B)

theorem cylinderPass_lower (F : LowerCylinder ι) : IsLowerSet (cylinderPass F) := by
  rintro x y hxy ⟨B,hB,hy⟩
  exact ⟨B,hB,lowerBoxEvent_lower B hxy hy⟩

theorem cylinderReject_notMem {F : LowerCylinder ι} (h : x ∈ cylinderReject F) :
    x ∉ cylinderPass F := by
  rintro ⟨B,hB,hx⟩
  exact lowerBoxExclusion_notMem (h B hB) hx

end FPP3

open MeasureTheory ProbabilityTheory TopologicalSpace Set Filter
open scoped ENNReal Topology

namespace FPP3

variable {ι J : Type*} {x y : ι → ℝ} {K L : Set (ι → ℝ)}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A : Set Ω} {G : Ω → ι → ℝ} {ε : ℝ}

theorem one_lower_box (hL : IsCompact L) (hx : ∀ y ∈ L, ¬ y ≤ x) :
    ∃ B : LowerBox ι, x ∈ lowerBoxEvent B ∧ L ⊆ lowerBoxExclusion B := by
  classical
  let I := {p : ι × ℝ // x p.1 < p.2}
  let U := fun p : I => {y : ι → ℝ | p.val.2 < y p.val.1}
  have ho : ∀ p : I, IsOpen (U p) := fun p => isOpen_lt continuous_const (continuous_apply p.val.1)
  have he : L ⊆ ⋃ p, U p := by
    intro y hy
    have hs : ∃ i, x i < y i := by
      by_contra hn
      exact hx y hy fun i => le_of_not_gt fun h => hn ⟨i,h⟩
    obtain ⟨i,hi⟩ := hs
    obtain ⟨r,hr,hr'⟩ := exists_between hi
    exact mem_iUnion.mpr ⟨⟨(i,r),hr⟩,hr'⟩
  obtain ⟨F,hF⟩ := hL.elim_finite_subcover U ho he
  refine ⟨F.image Subtype.val,?_,?_⟩
  · intro p hp
    obtain ⟨q,hq,rfl⟩ := Finset.mem_image.mp hp
    exact q.property
  · intro y hy
    obtain ⟨q,hq,hy'⟩ := mem_iUnion₂.mp (hF hy)
    exact ⟨q.val,Finset.mem_image_of_mem _ hq,hy'⟩

theorem compact_separation (hK : IsCompact K) (hL : IsCompact L)
    (h : ∀ x ∈ K, ∀ y ∈ L, ¬ y ≤ x) :
    ∃ F : LowerCylinder ι, K ⊆ cylinderPass F ∧ L ⊆ cylinderReject F := by
  classical
  let I := {B : LowerBox ι // L ⊆ lowerBoxExclusion B}
  let U := fun B : I => lowerBoxEvent B.val
  have he : K ⊆ ⋃ B, U B := by
    intro x hx
    obtain ⟨B,hB,hB'⟩ := one_lower_box hL (h x hx)
    exact mem_iUnion.mpr ⟨⟨B,hB'⟩,hB⟩
  obtain ⟨J,hJ⟩ := hK.elim_finite_subcover U (fun _ => lowerBoxEvent_open _) he
  refine ⟨J.image Subtype.val,?_,?_⟩
  · intro x hx
    obtain ⟨B,hB,hx'⟩ := mem_iUnion₂.mp (hJ hx)
    exact ⟨B.val,Finset.mem_image_of_mem _ hB,hx'⟩
  · intro y hy B hB
    obtain ⟨D,hD,rfl⟩ := Finset.mem_image.mp hB
    exact D.property hy

end FPP3
