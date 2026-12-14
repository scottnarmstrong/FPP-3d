module

public import FPP3.Prism.CountablePaths
public import IsotropicVariance.Infra.Example.LocalDensity

/-!
# Measurable near-minimizers with countable range

For bounded continuous uniformly positive densities the passage time is
a countable infimum of measurable path costs. Selecting the first success
in a countable approximation provides measurable crossing records, with
no assertion about uniqueness of a minimizing path.
-/

public section

open MeasureTheory TopologicalSpace IsotropicVariance Set Metric
open scoped Distributions ENNReal

namespace FPP3

variable {m : ℕ} {a b ε : ℝ} {Ω : Type*} [MeasurableSpace Ω] [Nonempty Ω]
  {q : Ω → Pt m → ℝ}

omit [MeasurableSpace Ω] in
/-- The countable family is uniform in the medium. -/
theorem passage_eq_countable_inf (hc : ∀ ω, Continuous (q ω))
    (ha : 0 < a) (hb : ∀ ω z, a ≤ q ω z ∧ q ω z ≤ b) (x y : Pt m) :
    ∃ γ : ℕ × ℕ → RectifiableCurve (Pt m),
      (∀ j, (γ j).toFun 0 = x ∧ (γ j).toFun 1 = y) ∧
      ∀ ω, passageTime (q ω) x y = ⨅ j, pathCost (q ω) (γ j) := by
  choose Γ hxy hcost using fun k : ℕ =>
    countable_near_paths q hc ha hb x y (show 0 < 1 / ((k : ℝ) + 1) by positivity)
  let γ := fun j : ℕ × ℕ => Γ j.1 j.2
  refine ⟨γ, fun j => hxy _ _, fun ω => le_antisymm ?_ ?_⟩
  · exact le_ciInf fun j => passage_le_pathCost (fun z => (hb ω z).2)
      (γ j) (hxy _ _).1 (hxy _ _).2
  have hbounded : BddBelow (Set.range fun j => pathCost (q ω) (γ j)) :=
    ⟨0, by rintro _ ⟨j, rfl⟩; exact ENNReal.toReal_nonneg⟩
  refine le_of_forall_pos_le_add fun δ hδ => ?_
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hδ
  obtain ⟨j, hj⟩ := hcost k ω
  exact (ciInf_le hbounded (k, j)).trans (hj.trans (add_le_add le_rfl hk.le))

/-- Ordinary Borel measurability on any original sample space. -/
theorem continuous_density_passage_measurable (hm : Measurable (Function.uncurry q))
    (hc : ∀ ω, Continuous (q ω)) (ha : 0 < a)
    (hb : ∀ ω z, a ≤ q ω z ∧ q ω z ≤ b) (x y : Pt m) :
    Measurable fun ω => passageTime (q ω) x y := by
  obtain ⟨γ, _, he⟩ := passage_eq_countable_inf hc ha hb x y
  simp_rw [he]
  exact Measurable.iInf fun j => pathCost_measurable hm (γ j)

/-- The selected index is measurable and all its possible curves
have the desired endpoints. Near optimality holds pointwise. -/
theorem measurable_near_path (hm : Measurable (Function.uncurry q))
    (hc : ∀ ω, Continuous (q ω)) (ha : 0 < a)
    (hb : ∀ ω z, a ≤ q ω z ∧ q ω z ≤ b) (x y : Pt m) (hε : 0 < ε) :
    ∃ (γ : ℕ → RectifiableCurve (Pt m)) (s : Ω → ℕ), Measurable s ∧
      (∀ j, (γ j).toFun 0 = x ∧ (γ j).toFun 1 = y) ∧
      ∀ ω, NearCurve (q ω) ε (γ (s ω)) := by
  classical
  obtain ⟨γ, hxy, hcost⟩ := countable_near_paths q hc ha hb x y hε
  have ht := continuous_density_passage_measurable hm hc ha hb x y
  have hs : Measurable (fun ω => Nat.find (hcost ω)) :=
    measurable_find hcost fun i => measurableSet_le
      (pathCost_measurable hm (γ i)) (ht.add_const ε)
  exact ⟨γ, _, hs, hxy, fun ω =>
    (pathCost_near_iff (fun z => (hb ω z).2) hε.le _ (hxy _).1 (hxy _).2).mpr
      (Nat.find_spec (hcost ω))⟩

variable {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}

theorem configuration_density_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1)
    (hc : Continuous σ) : Measurable (Function.uncurry (convolutionDensity f σ)) :=
  hc.measurable.comp (Infra.Example.measurable_convolution f hs)

theorem configuration_passage_measurable (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (x y : Pt m) :
    Measurable fun ν => passageTime (convolutionDensity f σ ν) x y :=
  continuous_density_passage_measurable (configuration_density_measurable hs hc)
    (fun ν => hc.comp (Infra.Example.continuous_convolution f hs ν)) ha (fun _ _ => hb _) x y

theorem configuration_near_path (hs : tsupport ⇑f ⊆ closedBall 0 1) (hc : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (x y : Pt m) (hε : 0 < ε) :
    ∃ (γ : ℕ → RectifiableCurve (Pt m)) (s : WhiteNoiseConfig (Pt m) → ℕ), Measurable s ∧
      (∀ j, (γ j).toFun 0 = x ∧ (γ j).toFun 1 = y) ∧
      ∀ ν, NearCurve (convolutionDensity f σ ν) ε (γ (s ν)) :=
  measurable_near_path (configuration_density_measurable hs hc)
    (fun ν => hc.comp (Infra.Example.continuous_convolution f hs ν)) ha (fun _ _ => hb _)
    x y hε

end FPP3
