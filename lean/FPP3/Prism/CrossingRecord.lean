module

public import FPP3.Prism.PriceCuts
public import FPP3.Prism.Selection
public import Mathlib.MeasureTheory.Function.Floor
import Mathlib.Tactic.Linarith

/-!
# The crossing record

The first component records the transverse coordinates. The second
records the passage time from the origin to the actual crossing on
the selected path. All three are rounded down on the same mesh.
-/

@[expose] public section

open MeasureTheory TopologicalSpace IsotropicVariance Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

abbrev CrossingRecord (M N : ℕ) := Grid M × Tick N

theorem crossingRecord_card (M N : ℕ) :
    Fintype.card (CrossingRecord M N) = (2 * M + 1) ^ 2 * (2 * N + 1) := by
  rw [Fintype.card_prod, grid_card, Fintype.card_fin]

noncomputable def recordCode (M N : ℕ) (u t : ℝ) (ρ : Pt 2 → ℝ)
    (γ : RectifiableCurve (Pt 2)) : CrossingRecord M N :=
  (crossingCode M u t γ, meshTick N u (arrival ρ γ t))

theorem meshTick_measurable (N : ℕ) (u : ℝ) : Measurable (meshTick N u) :=
  (measurable_of_countable (clipTick N)).comp (measurable_id.div_const u).floor

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}
  {s : WhiteNoiseConfig (Pt 2) → ℕ}

theorem arrival_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hm : Measurable s)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (t : ℝ) :
    Measurable fun ν => arrival (convolutionDensity f σ ν) (Γ (s ν)) t := by
  let F : ℕ × WhiteNoiseConfig (Pt 2) → ℝ :=
    fun p => arrival (convolutionDensity f σ p.2) (Γ p.1) t
  have hF : Measurable F := by
    refine measurable_from_prod_countable_right ?_
    intro j
    change Measurable (fun ν => passageTime (convolutionDensity f σ ν) 0
      (crossingPoint Pt.lon (Γ j) t))
    exact configuration_passage_measurable hs hc ha hb 0 (crossingPoint Pt.lon (Γ j) t)
  change Measurable (F ∘ fun ν => (s ν, ν))
  exact hF.comp (hm.prodMk measurable_id)

theorem recordCode_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hm : Measurable s)
    (Γ : ℕ → RectifiableCurve (Pt 2)) (M N : ℕ) (u t : ℝ) (d : CrossingRecord M N) :
    MeasurableSet {ν | recordCode M N u t (convolutionDensity f σ ν) (Γ (s ν)) = d} := by
  have hY := (measurable_of_countable (fun j => crossingCode M u t (Γ j))).comp hm
  have hX := (meshTick_measurable N u).comp (arrival_measurable hs hc ha hb hm Γ t)
  exact measurableSet_eq_fun (hY.prodMk hX) (measurable_const (a := d))

theorem price_ticks (N : ℕ) {u : ℝ} (hu : 0 < u) (l r : ℝ) :
    ∃ S : Finset (Tick N), S.card ≤ ⌈(r - l) / u⌉₊ + 1 ∧
      ∀ x ∈ Icc l r, meshTick N u x ∈ S := by
  let j := ⌊l / u⌋
  let q := ⌈(r - l) / u⌉₊
  let F : ℕ → Tick N := fun k => clipTick N (j + k)
  refine ⟨(Finset.range (q + 1)).image F,
    Finset.card_image_le.trans (Finset.card_range _).le, ?_⟩
  intro x hx
  have h₀ : j ≤ ⌊x / u⌋ := Int.floor_mono (div_le_div_of_nonneg_right hx.1 hu.le)
  have h₁ : ⌊x / u⌋ - j < (q : ℤ) + 1 := by
    have hh : (r - l) / u ≤ (q : ℝ) := Nat.le_ceil _
    rw [sub_div] at hh
    have h : (⌊x / u⌋ : ℝ) - j < (q : ℝ) + 1 := by
      unfold j
      linarith only [Int.floor_le (x / u), Int.lt_floor_add_one (l / u), hh,
        div_le_div_of_nonneg_right hx.2 hu.le]
    exact_mod_cast h
  refine Finset.mem_image.mpr ⟨(⌊x / u⌋ - j).toNat, Finset.mem_range.mpr (by omega), ?_⟩
  unfold F meshTick
  congr 1
  omega

end FPP3
