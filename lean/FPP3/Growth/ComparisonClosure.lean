module

public import FPP3.Growth.TubeComparison

/-!
# The separated path comparison is closed under weak limits

Treat finitely many tests first. On a common envelope one can extend
all the meshes while keeping the two families separated. Apply weak
convergence to open and closed mesh events, then exhaust the countable
test family.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {i : RationalStep} {μ : ProbabilityMeasure RationalField}
    {μₙ : ℕ → ProbabilityMeasure RationalField} {ρ R K H δ ε : ℝ}

variable {I : Type} {l₀ l₁ : I × Bool → ℚ} {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {C : I × Bool → RationalTrajectory → ℝ} {B : ℝ}

theorem ScaleLimit.finite_pairs [Finite I] (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : SeparatedPairs l₀ l₁ G) (hC : ∀ i, Continuous (C i)) :
    let A := pathPairHit G (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C)
    (μ : Measure RationalField).real (commonHit A) ≤
      ((μ : Measure RationalField).prod (μ : Measure RationalField)).real A := by
  dsimp only
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hcomp := h.regular.mono (fun _ hx => hx.1)
  have hg (i) := (hG i).1
  have ht := (action_mesh_limit hcomp hg hl hC).add_const ε
  refine ge_of_tendsto ht ?_
  obtain ⟨δ,B,H,hδ,_,hw⟩ := separated_uniform hG
  obtain ⟨K,hK,he⟩ := common_envelope h.1 h.2.1 hε l₀ l₁
  obtain ⟨A,hA⟩ := pair_caps hg hC
  choose R hR using fun i => eventually_mesh_recovery (hl i) hK hδ B H (A i + 1)
  filter_upwards [factorial_tendsto_atTop.eventually (eventually_all.mpr hR)] with n hn
  let C' := fun i w => C i w + 1 / ((n:ℝ) + 1)
  have hC' (i) : Continuous (C' i) := (hC i).add continuous_const
  have hr : 1 / ((n:ℝ) + 1) ≤ 1 := by rw [one_div]; exact inv_le_one_of_one_le₀ (by simp)
  have hA' (i) (w) (hm : w ∈ G i) : C' (i,false) w.1 ≤ A (i,false) + 1 ∧
      C' (i,true) w.2 ≤ A (i,true) + 1 :=
    ⟨add_le_add (hA i w hm).1 hr,add_le_add (hA i w hm).2 hr⟩
  apply le_trans (measureReal_mono (preimage_mono (action_strict_pair hl G C n)))
  refine open_closed_prod_bound h.2.2.2 (commonHit_open (pairMesh_open G l₀ l₁ C' _))
    (pairMesh_closed hg l₀ l₁ hC' _) hε.le ?_
  exact Eventually.of_forall fun j => mesh_pair_comparison (A := fun i => A i + 1)
    (R := R) (hν j).pairs (hν j).composes (he _ (hν j).scaled) hδ (Nat.factorial_pos n)
    hl hw hC' hA' hn

theorem ScaleLimit.pairs (h : ScaleLimit ρ μₙ μ)
    (hν : ∀ n, SlowBase (μₙ n) ρ) : RationalPairComparison μ := by
  intro I _ l₀ l₁ G C hl hG hC
  classical
  let U := pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) C
  let E := fun F : Finset I => commonHit
    (pathPairHit (I := F) (G ∘ Subtype.val) (U ∘ (fun x : F × Bool => (x.1.val,x.2))))
  have he : commonHit (pathPairHit G U) = ⋃ F, E F := by
    ext x
    constructor
    · rintro ⟨i,w,hw,hx,hy⟩
      exact mem_iUnion.mpr ⟨{i},⟨i,by simp⟩,w,hw,hx,hy⟩
    · intro hx
      obtain ⟨F,i,w,hw,hx,hy⟩ := mem_iUnion.mp hx
      exact ⟨i.val,w,hw,hx,hy⟩
  have hd : Monotone E := by
    rintro F F' hF x ⟨i,w,hw,hx,hy⟩
    exact ⟨⟨i.val,hF i.property⟩,w,hw,hx,hy⟩
  change (μ : Measure RationalField).real (commonHit (pathPairHit G U)) ≤
    ((μ : Measure RationalField).prod (μ : Measure RationalField)).real (pathPairHit G U)
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _),he,hd.measure_iUnion]
  refine iSup_le fun F => ?_
  let ι := (fun x : F × Bool => (x.1.val,x.2))
  have hi := h.finite_pairs (l₀ := l₀ ∘ ι) (l₁ := l₁ ∘ ι)
    (G := G ∘ (Subtype.val : F → I)) (C := C ∘ ι) hν
    (fun i => hl (ι i)) (fun i => hG i.val) (fun i => hC (ι i))
  dsimp only at hi
  rw [measureReal_def,measureReal_def,ENNReal.toReal_le_toReal
    (measure_ne_top _ _) (measure_ne_top _ _)] at hi
  refine hi.trans (measure_mono ?_)
  rintro z ⟨i,w,hw,hx,hy⟩
  exact ⟨i.val,w,hw,hx,hy⟩

end FPP3
