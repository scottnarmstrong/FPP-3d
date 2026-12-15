module

public import FPP3.Braids.CloneWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Paired comparison with arbitrary closed path constraints and no external modulus
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}
variable {A : Set RationalField} {Q : ProbabilityMeasure (RationalField × RationalField)}
variable {G : Set (RationalTrajectory × RationalTrajectory)}
variable {I : Type} {l₀ l₁ : I × Bool → ℚ}
    {F : I → Set (RationalTrajectory × RationalTrajectory)}
    {A₀ : I × Bool → RationalTrajectory → ℝ}

def LocalPairConstraints (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) : Prop :=
  (∀ i, IsClosed (F i)) ∧ (∀ i, Continuous (A₀ i)) ∧
  (∀ i w w' u u', (Icc (l₀ (i,false)) (l₁ (i,false))).EqOn w u →
    (Icc (l₀ (i,true)) (l₁ (i,true))).EqOn w' u' → (w,w') ∈ F i → (u,u') ∈ F i) ∧
  (∀ i w u, (Icc (l₀ i) (l₁ i)).EqOn w u → A₀ i w = A₀ i u)

def cloneFamily (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory)) (i : I × ℕ) :
    Set (RationalTrajectory × RationalTrajectory) :=
  cloneWindow (F i.1) (l₀ (i.1,false)) (l₁ (i.1,false)) (l₀ (i.1,true)) (l₁ (i.1,true)) i.2

def cloneTimes (l : I × Bool → ℚ) (i : (I × ℕ) × Bool) : ℚ := l (i.1.1,i.2)

def cloneBudget (A₀ : I × Bool → RationalTrajectory → ℝ)
    (i : (I × ℕ) × Bool) : RationalTrajectory → ℝ := A₀ (i.1.1,i.2)

def cloneHit (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) : Set (RationalField × RationalField) :=
  pathPairHit (cloneFamily l₀ l₁ F) (pairBudget (cloneTimes l₀) (cloneTimes l₁)
    (fun i => Icc (cloneTimes l₀ i) (cloneTimes l₁ i)) (cloneBudget A₀))

def pairHit (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) : Set (RationalField × RationalField) :=
  pathPairHit F (pairBudget l₀ l₁ (fun i => Icc (l₀ i) (l₁ i)) A₀)

def disjointHit (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) : Set (RationalField × RationalField) :=
  pairHit l₀ l₁ (fun i => F i ∩ {z | ∃ δ : ℝ, 0 < δ ∧
    RationalGraphGap (l₀ (i,false)) (l₁ (i,false)) (l₀ (i,true)) (l₁ (i,true)) δ z.1 z.2}) A₀

theorem cloneFamily_separated (l₀ l₁ : I × Bool → ℚ) (hF : ∀ i, IsClosed (F i)) :
    SeparatedPairs (cloneTimes l₀) (cloneTimes l₁) (cloneFamily l₀ l₁ F) := by
  intro i
  refine ⟨cloneWindow_compact (hF i.1) _ _ _ _ i.2,1/((i.2:ℝ)+1)/4,i.2,i.2,by positivity,?_⟩
  intro w hw
  exact ⟨hw.1.1,hw.1.2,hw.2.2.separated (by positivity)⟩

theorem cloneHit_disjoint (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) :
    cloneHit l₀ l₁ F A₀ ⊆ disjointHit l₀ l₁ F A₀ := by
  rintro z ⟨i,w,hw,h₁,h₂⟩
  exact ⟨i.1,w,⟨hw.2.1,_,by positivity,hw.2.2⟩,h₁,h₂⟩

theorem disjointHit_pair (l₀ l₁ : I × Bool → ℚ)
    (F : I → Set (RationalTrajectory × RationalTrajectory))
    (A₀ : I × Bool → RationalTrajectory → ℝ) :
    disjointHit l₀ l₁ F A₀ ⊆ pairHit l₀ l₁ F A₀ := by
  rintro z ⟨i,w,hw,h₁,h₂⟩
  exact ⟨i,w,hw.1,h₁,h₂⟩


theorem compact_action_witness (hX : GlobalEnvelope X) (hab : a < b)
    (hw : ActionLe X w (Icc a b) a b D) :
    ∃ B H : ℝ, ∃ u ∈ pathWindow (Icc a b) univ B H,
      (Icc a b).EqOn w u ∧ ActionLe X u (Icc a b) a b D := by
  obtain ⟨K,hK,hl⟩ := hX a b
  have ht : 0 ≤ (b:ℝ)-(a:ℝ) := sub_nonneg.mpr (by exact_mod_cast hab.le)
  have ha := left_mem_Icc.mpr hab.le
  have hb := right_mem_Icc.mpr hab.le
  have he : (Icc a b).EqOn w ((Icc a b).indicator w) :=
    fun i hi => (indicator_of_mem hi w).symm
  exact ⟨_,_,_,action_zero_window hl hK ht le_rfl (Subset.refl _) ha hb le_rfl hw
    (fun _ _ => mem_univ _),he,actionLe_eqOn (Subset.refl _) ha hb hw he⟩

theorem cloneHit_of_disjoint (hl : ∀ i, l₀ i < l₁ i)
    (hF : LocalPairConstraints l₀ l₁ F A₀) (hX : GlobalEnvelope X) (hY : GlobalEnvelope Y)
    (h : (X,Y) ∈ disjointHit l₀ l₁ F A₀) : (X,Y) ∈ cloneHit l₀ l₁ F A₀ := by
  obtain ⟨i,w,⟨hw,δ,hδ,hg⟩,h₁,h₂⟩ := h
  obtain ⟨_,_,u,hu,hu',hu''⟩ := compact_action_witness hX (hl (i,false)) h₁
  obtain ⟨_,_,v,hv,hv',hv''⟩ := compact_action_witness hY (hl (i,true)) h₂
  have hh := hF.2.2.1 i _ _ _ _ hu' hv' hw
  obtain ⟨n,hn⟩ := (cloneWindow_exhaustion hu hv hh hδ (hg.eqOn hu' hv')).exists
  rw [hF.2.2.2 _ _ _ hu'] at hu''
  rw [hF.2.2.2 _ _ _ hv'] at hv''
  exact ⟨(i,n),(u,v),hn,hu'',hv''⟩


theorem clone_comparison [Countable I] (hν : InterpolatedLimit ν)
    (hl : ∀ i, l₀ i < l₁ i) (hF : LocalPairConstraints l₀ l₁ F A₀) :
    (ν : Measure RationalField).real (commonHit (disjointHit l₀ l₁ F A₀)) ≤
      ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
        (pairHit l₀ l₁ F A₀) := by
  have hh : commonHit (disjointHit l₀ l₁ F A₀) ≤ᵐ[(ν : Measure RationalField)]
      commonHit (cloneHit l₀ l₁ F A₀) :=
    hν.global_envelope.mono fun _ hX => cloneHit_of_disjoint hl hF hX hX
  have he := hν.2.2.1 (I × ℕ) (cloneTimes l₀) (cloneTimes l₁) (cloneFamily l₀ l₁ F)
    (cloneBudget A₀) (fun _ => hl _) (cloneFamily_separated l₀ l₁ hF.1) (fun _ => hF.2.1 _)
  exact (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hh)).trans
    (he.trans (measureReal_mono ((cloneHit_disjoint _ _ _ _).trans (disjointHit_pair _ _ _ _))))

end FPP3
