module

public import FPP3.Braids.TrackGraph
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The closed graph of a finite-action path is a continuous extension
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}
variable {ζ : ℝ} {w' : RationalTrajectory}

theorem trackGraph_full (h : TracksIn a b B w) (ht : t ∈ Icc (a:ℝ) (b:ℝ)) :
    ∃ x : BraidSpace, (t,x) ∈ trackGraph a b w := by
  rcases ht.1.eq_or_lt with he | he
  · have hab : a ≤ b := by exact_mod_cast he.trans_le ht.2
    exact ⟨_,he ▸ trackGraph_mem (left_mem_Icc.mpr hab) w⟩
  suffices hh : t ∈ Prod.fst '' trackGraph a b w by
    obtain ⟨⟨t',x⟩,hx,he⟩ := hh
    exact ⟨x,he ▸ hx⟩
  by_contra hf
  obtain ⟨δ,hδ,hu⟩ := isOpen_iff.mp
    (h.graph_compact.image continuous_fst).isClosed.isOpen_compl t hf
  obtain ⟨i,hi,hi'⟩ := exists_rat_btwn (max_lt he (sub_lt_self t hδ))
  have hl := (max_lt_iff.mp hi).1
  have hr := hi'.trans_le ht.2
  have hm : i ∈ Icc a b := ⟨by exact_mod_cast hl.le,by exact_mod_cast hr.le⟩
  have hc : (i:ℝ) ∈ ball t δ := by
    rw [mem_ball,Real.dist_eq,abs_lt]
    constructor <;> linarith only [(max_lt_iff.mp hi).2,hi',hδ]
  exact hu hc ⟨_,trackGraph_mem hm w,rfl⟩

theorem graph_relation_closed (K : ℝ) :
    IsClosed {z : (ℝ × BraidSpace) × (ℝ × BraidSpace) |
      dist z.1.2 z.2.2 ≤ K * √|z.1.1-z.2.1|} := by
  exact isClosed_le (continuous_fst.snd.dist continuous_snd.snd)
    (continuous_const.mul (continuous_fst.fst.sub continuous_snd.fst).abs.sqrt)

theorem closed_binary_on_closure {M : Type*} [TopologicalSpace M] {S : Set M}
    {A : Set (M × M)} (hA : IsClosed A) (h : ∀ p ∈ S, ∀ q ∈ S, (p,q) ∈ A) :
    ∀ p ∈ closure S, ∀ q ∈ closure S, (p,q) ∈ A := by
  have hh : S ×ˢ S ⊆ A := fun z hz => h z.1 hz.1 z.2 hz.2
  have hu := closure_minimal hh hA
  rw [closure_prod_eq] at hu
  exact fun p hp q hq => hu (show (p,q) ∈ closure S ×ˢ closure S from ⟨hp,hq⟩)

theorem graph_closure_modulus {S : Set (ℝ × BraidSpace)}
    (h : ∀ p ∈ S, ∀ q ∈ S, dist p.2 q.2 ≤ K * √|p.1-q.1|) :
    ∀ p ∈ closure S, ∀ q ∈ closure S, dist p.2 q.2 ≤ K * √|p.1-q.1| :=
  closed_binary_on_closure (graph_relation_closed K) h

theorem trackGraph_modulus (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hw : ActionLe X w (Icc a b) a b D) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ p ∈ trackGraph a b w, ∀ q ∈ trackGraph a b w,
      dist p.2 q.2 ≤ K * √|p.1-q.1| := by
  obtain ⟨C,hC,hl⟩ := hX a b
  let T := (b:ℝ)-a
  let K := actionModulus T C ‖w a‖ D
  have hT : 0 ≤ T := sub_nonneg.mpr (by exact_mod_cast hab)
  refine ⟨K,sqrt_nonneg _,graph_closure_modulus ?_⟩
  rintro _ ⟨i,hi,rfl⟩ _ ⟨j,hj,rfl⟩
  change dist (w i) (w j) ≤ K * √|(i:ℝ)-j|
  have hm {l m : ℚ} (hl' : l ∈ Icc a b) (hm' : m ∈ Icc a b) (hlm : l ≤ m) :=
    action_modulus hl hC hT le_rfl (Subset.refl _) (left_mem_Icc.mpr hab)
      (right_mem_Icc.mpr hab) le_rfl hw hl' hm' hlm
  rcases le_total i j with hij | hij
  · rw [abs_sub_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hij))]
    exact hm hi hj hij
  rw [dist_comm,abs_of_nonneg (sub_nonneg.mpr (by exact_mod_cast hij))]
  exact hm hj hi hij

theorem trackGraph_unique (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hw : ActionLe X w (Icc a b) a b D)
    (hx : (t,x) ∈ trackGraph a b w) (hy : (t,y) ∈ trackGraph a b w) : x = y := by
  obtain ⟨K,_,hk⟩ := trackGraph_modulus hX hab hw
  have hh := hk (t,x) hx (t,y) hy
  exact dist_le_zero.mp (by simpa using hh)

theorem graph_holder_continuous {S : Set ℝ} {g : S → BraidSpace} (hK : 0 ≤ K)
    (hg : ∀ u v : S, dist (g u) (g v) ≤ K * √|u.val-v.val|) :
    Continuous g := by
  rw [Metric.continuous_iff]
  intro t ε hε
  refine ⟨(ε/(K+1))^2,by positivity,?_⟩
  intro u hu
  rw [Subtype.dist_eq,Real.dist_eq] at hu
  have hh := Real.sqrt_lt_sqrt (abs_nonneg _) hu
  rw [Real.sqrt_sq (by positivity : 0 ≤ ε/(K+1))] at hh
  exact (hg u t).trans_lt ((mul_lt_mul_of_le_of_lt_of_nonneg_of_pos (by linarith : K ≤ K+1) hh
    (sqrt_nonneg _) (by positivity)).trans_eq (mul_div_cancel₀ _ (by positivity)))

theorem trackGraph_extension (hX : GlobalEnvelope X) (hab : a ≤ b)
    (hw : ActionLe X w (Icc a b) a b D) (h : TracksIn a b B w) :
    ∃ g : C(Icc (a:ℝ) (b:ℝ),BraidSpace), ∀ t : Icc (a:ℝ) (b:ℝ), ((t:ℝ),g t) ∈ trackGraph a b w := by
  choose g hg using fun t : Icc (a:ℝ) (b:ℝ) => trackGraph_full h t.property
  obtain ⟨K,hK,hk⟩ := trackGraph_modulus hX hab hw
  have hc : Continuous g := graph_holder_continuous hK (fun u v =>
    hk (u.val,g u) (hg u) (v.val,g v) (hg v))
  exact ⟨⟨g,hc⟩,hg⟩

end FPP3
