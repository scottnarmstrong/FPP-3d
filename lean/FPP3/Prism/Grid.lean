module

public import FPP3.Prism.Lag
public import IsotropicVariance.Paper.Proofs.Labels.Geometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Finite transverse meshes in dimension three

The mesh uses the two transverse coordinate floors. The ambient box is
large enough to contain the path, so clipping is inactive on all actual
crossings. A fixed number of colors suffices to separate the centers.
-/

@[expose] public section

open MeasureTheory IsotropicVariance IsotropicVariance.Paper IsotropicVariance.Paper.Proofs

namespace FPP3

/-- A signed position in an integer box, encoded by a nonnegative index. -/
abbrev Tick (M : ℕ) := Fin (2 * M + 1)

def clipTick (M : ℕ) (z : ℤ) : Tick M :=
  ⟨min (z + M).toNat (2 * M), Nat.lt_succ_of_le (min_le_right _ _)⟩

def tickValue {M : ℕ} (u : Tick M) : ℤ := u.val - (M : ℤ)

theorem clipTick_value {M : ℕ} {z : ℤ} (hz : -(M : ℤ) ≤ z ∧ z ≤ M) :
    tickValue (clipTick M z) = z := by
  simp only [clipTick, tickValue]
  omega

theorem tickValue_injective {M : ℕ} : Function.Injective (tickValue (M := M)) := by
  intro u v h
  unfold tickValue at h
  exact Fin.ext (by omega)

noncomputable def meshTick (M : ℕ) (s x : ℝ) : Tick M := clipTick M ⌊x / s⌋

theorem meshTick_floor {M : ℕ} {s x : ℝ} (hs : 0 < s) (hx : |x| ≤ s * M) :
    tickValue (meshTick M s x) = ⌊x / s⌋ := by
  apply clipTick_value
  constructor
  · rw [Int.le_floor, le_div_iff₀ hs]
    push_cast
    linarith only [(abs_le.mp hx).1]
  have h : (⌊x / s⌋ : ℝ) ≤ M :=
    (Int.floor_le _).trans ((div_le_iff₀' hs).mpr (abs_le.mp hx).2)
  exact_mod_cast h

theorem meshTick_error {M : ℕ} {s x : ℝ} (hs : 0 < s) (hx : |x| ≤ s * M) :
    |x - s * tickValue (meshTick M s x)| ≤ s := by
  rw [meshTick_floor hs hx, abs_le]
  have hl := (le_div_iff₀' hs).mp (Int.floor_le (x / s))
  have hu := (div_lt_iff₀' hs).mp (Int.lt_floor_add_one (x / s))
  constructor <;> linarith

abbrev Grid (M : ℕ) := Fin 2 → Tick M

theorem grid_card (M : ℕ) : Fintype.card (Grid M) = (2 * M + 1) ^ 2 := by
  rw [Fintype.card_fun, Fintype.card_fin, Fintype.card_fin]

noncomputable def gridCode (M : ℕ) (s : ℝ) (x : Pt 2) : Grid M :=
  fun i => meshTick M s (Pt.tr x i)

noncomputable def gridCenter {M : ℕ} (s t : ℝ) (g : Grid M) : Pt 2 :=
  Pt.mk t (WithLp.toLp 2 fun i => s * tickValue (g i))

theorem gridCenter_depth {M : ℕ} (s t : ℝ) (g : Grid M) : Pt.lon (gridCenter s t g) = t := rfl

theorem grid_distance {M : ℕ} {s : ℝ} {x : Pt 2} (hs : 0 < s) (hx : ‖x‖ ≤ s * M) :
    dist x (gridCenter s (Pt.lon x) (gridCode M s x)) ≤ 2 * s := by
  let z := gridCenter s (Pt.lon x) (gridCode M s x)
  have hc (i : Fin 2) : (Pt.tr x i - Pt.tr z i) ^ 2 ≤ s ^ 2 := by
    have hh := meshTick_error hs ((Profiles.abs_tr_apply_le_norm x i).trans hx)
    exact sq_le_sq.mpr (hh.trans (le_abs_self s))
  have hh : dist x z ^ 2 ≤ (2 * s) ^ 2 := by
    rw [Labels.dist_eq_norm_tr_sub (show Pt.lon x = Pt.lon z by rfl),
      EuclideanSpace.real_norm_sq_eq, Fin.sum_univ_two]
    change (Pt.tr x 0 - Pt.tr z 0) ^ 2 + (Pt.tr x 1 - Pt.tr z 1) ^ 2 ≤ _
    nlinarith only [hc 0, hc 1, sq_nonneg s]
  exact le_of_sq_le_sq hh (by positivity)

/-- Residue classes of spatial indices, independent of the ambient radius. -/
def gridColor {M : ℕ} (g : Grid M) : Fin 2 → Fin 32 :=
  fun i => ⟨(g i).val % 32, Nat.mod_lt _ (by norm_num)⟩

theorem gridColor_separation {M : ℕ} {s : ℝ} (hs : 0 < s) (t : ℝ)
    {g h : Grid M} (hcol : gridColor g = gridColor h) (hne : h ≠ g) :
    24 * s < dist (gridCenter s t g) (gridCenter s t h) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have he : (g i).val % 32 = (h i).val % 32 := congrArg Fin.val (congrFun hcol i)
  have ha : (32 : ℤ) ≤ |tickValue (g i) - tickValue (h i)| := by
    have hv : (h i).val ≠ (g i).val := fun e => hi (Fin.ext e)
    unfold tickValue
    by_contra! hsmall
    have := abs_lt.mp hsmall
    omega
  have hb : (32 : ℝ) ≤ |(tickValue (g i) : ℝ) - tickValue (h i)| := by exact_mod_cast ha
  have hh := Labels.abs_tr_sub_le_dist (gridCenter s t g) (gridCenter s t h) i
  change |s * tickValue (g i) - s * tickValue (h i)| ≤ _ at hh
  rw [← mul_sub, abs_mul, abs_of_pos hs] at hh
  linarith only [mul_le_mul_of_nonneg_left hb hs.le, hh, hs]

end FPP3
