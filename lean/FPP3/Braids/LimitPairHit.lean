module

public import FPP3.Braids.OpenClosedPair
public import FPP3.Braids.RecordMeshPair
public import FPP3.Braids.SpatialIndependence
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing disjoint occurrence to compact path relations on a fixed mesh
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
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {U : I × Bool → RationalField → RationalTrajectory → Prop}

def pathPairHit (G : I → Set (RationalTrajectory × RationalTrajectory))
    (U : I × Bool → RationalField → RationalTrajectory → Prop) :
    Set (RationalField × RationalField) :=
  {z | ∃ i, ∃ w ∈ G i, U (i,false) z.1 w.1 ∧ U (i,true) z.2 w.2}

def commonHit (A : Set (RationalField × RationalField)) : Set RationalField :=
  (fun X => (X,X)) ⁻¹' A

theorem commonHit_open {D : Set (RationalField × RationalField)} (h : IsOpen D) :
    IsOpen (commonHit D) :=
  h.preimage (continuous_id.prodMk continuous_id)

theorem commonHit_closed {D : Set (RationalField × RationalField)} (h : IsClosed D) :
    IsClosed (commonHit D) :=
  h.preimage (continuous_id.prodMk continuous_id)

theorem pathPairHit_open (G : I → Set (RationalTrajectory × RationalTrajectory))
    (hU : ∀ i w, IsOpen {X | U i X w}) : IsOpen (pathPairHit G U) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro z ⟨i,w,hw,hx,hy⟩
  refine ⟨{X | U (i,false) X w.1} ×ˢ {X | U (i,true) X w.2},?_,
    (hU _ _).prod (hU _ _),hx,hy⟩
  exact fun _ h => ⟨i,w,hw,h.1,h.2⟩

theorem pathPairHit_closed [Finite I] (hG : ∀ i, IsCompact (G i))
    (hU : ∀ i, IsClosed {z : RationalField × RationalTrajectory | U i z.1 z.2}) :
    IsClosed (pathPairHit G U) := by
  unfold pathPairHit
  rw [Set.ofPred_exists]
  refine isClosed_iUnion_of_finite fun i => closed_witness (hG i) ?_
  exact ((hU (i,false)).preimage
    ((continuous_fst.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))).inter
      ((hU (i,true)).preimage
        ((continuous_snd.comp continuous_fst).prodMk (continuous_snd.comp continuous_snd)))

theorem pathPairHit_dense {D : ∀ i, Set (G i)} (hD : ∀ i, Dense (D i))
    (hU : ∀ i X, IsOpen {w | U i X w}) (z : RationalField × RationalField) :
    z ∈ pathPairHit G U ↔ ∃ r : Σ i, D i,
      U (r.1,false) z.1 r.2.val.val.1 ∧ U (r.1,true) z.2 r.2.val.val.2 := by
  constructor
  · rintro ⟨i,w,hw,hx,hy⟩
    obtain ⟨y,hy',hy''⟩ := (hD i).exists_mem_open
      (((hU (i,false) z.1).prod (hU (i,true) z.2)).preimage
        (continuous_subtype_val (p := fun y => y ∈ G i))) ⟨⟨w,hw⟩,hx,hy⟩
    exact ⟨⟨i,y,hy'⟩,hy''⟩
  · rintro ⟨r,hx,hy⟩
    exact ⟨r.1,r.2.val.val,r.2.val.property,hx,hy⟩

end FPP3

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
variable {I J : Type*} {l₀ l₁ : I → ℚ} {α β : J → I}
    {X₀ X₁ : J → RationalTrajectory} {c₀ c₁ : J → ℝ}
variable {G : I → Set (RationalTrajectory × RationalTrajectory)}
    {U : I × Bool → RationalField → RationalTrajectory → Prop}
variable {l₀' l₁' : I × Bool → ℚ} {C : I × Bool → RationalTrajectory → ℝ}

def pairMeshTest (R : ℝ → ℝ → Prop) (l₀ l₁ : I × Bool → ℚ) (C : I × Bool → RationalTrajectory → ℝ)
    (N : ℕ) (i : I × Bool) (X : RationalField) (w : RationalTrajectory) : Prop :=
  R (meshCost X w (uniformTimes (l₀ i) (l₁ i) N) N) (C i w)

theorem pairMesh_open (G : I → Set (RationalTrajectory × RationalTrajectory))
    (l₀ l₁ : I × Bool → ℚ) (C : I × Bool → RationalTrajectory → ℝ) (N : ℕ) :
    IsOpen (pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N)) := by
  apply pathPairHit_open
  intro i w
  exact isOpen_lt ((meshCost_continuous _ _).comp
    (continuous_id.prodMk continuous_const)) continuous_const

theorem pairMesh_closed [Finite I] (hG : ∀ i, IsCompact (G i))
    (l₀ l₁ : I × Bool → ℚ) {C : I × Bool → RationalTrajectory → ℝ} (hC : ∀ i, Continuous (C i)) (N : ℕ) :
    IsClosed (pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N)) := by
  apply pathPairHit_closed hG
  intro i
  exact isClosed_le (meshCost_continuous _ _) ((hC i).comp continuous_snd)

theorem pairMesh_subset (G : I → Set (RationalTrajectory × RationalTrajectory))
    (l₀ l₁ : I × Bool → ℚ) (C : I × Bool → RationalTrajectory → ℝ) (N : ℕ) :
    pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N) ⊆
      pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N) := by
  rintro z ⟨i,w,hw,hx,hy⟩
  exact ⟨i,w,hw,le_of_lt hx,le_of_lt hy⟩

theorem pairMesh_dense {D : ∀ i, Set (G i)} (hD : ∀ i, Dense (D i))
    (l₀ l₁ : I × Bool → ℚ) {C : I × Bool → RationalTrajectory → ℝ} (hC : ∀ i, Continuous (C i)) (N : ℕ) :
    pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N) =
      pairedEvent
        (meshPass l₀ l₁ (fun r : Σ i, D i => (r.1,false)) (fun r => r.2.val.val.1)
          (fun r => C (r.1,false) r.2.val.val.1) N)
        (meshPass l₀ l₁ (fun r : Σ i, D i => (r.1,true)) (fun r => r.2.val.val.2)
          (fun r => C (r.1,true) r.2.val.val.2) N) := by
  ext z
  apply pathPairHit_dense hD
  intro i X
  exact isOpen_lt ((meshCost_continuous _ _).comp
    (continuous_const.prodMk continuous_id)) (hC i)

end FPP3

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

def PairWindow (l₀ l₁ : I × Bool → ℚ) (G : I → Set (RationalTrajectory × RationalTrajectory))
    (δ B H : ℝ) : Prop :=
  ∀ i, ∀ w ∈ G i,
    w.1 ∈ pathWindow (Icc (l₀ (i,false)) (l₁ (i,false))) univ B H ∧
    w.2 ∈ pathWindow (Icc (l₀ (i,true)) (l₁ (i,true))) univ B H ∧
    GraphSeparated δ (l₀ (i,false)) (l₁ (i,false)) (l₀ (i,true)) (l₁ (i,true)) w.1 w.2

theorem record_pair_hit [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : PairWindow l₀ l₁ G δ B H) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ᶠ j in atTop, ∀ C : I × Bool → RationalTrajectory → ℝ,
      (∀ i, Continuous (C i)) →
      let Q := (rationalLaw hμ hf hσ ha hb L M j : Measure RationalField)
      let A := pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N)
      Q.real (commonHit A) ≤ (Q.prod Q).real A + ε := by
  choose D hDc hD using fun i => TopologicalSpace.exists_countable_dense (G i)
  let : ∀ i, Countable (D i) := fun i => (hDc i).to_subtype
  let J := Σ i, D i
  let α : J → I × Bool := fun r => (r.1,false)
  let β : J → I × Bool := fun r => (r.1,true)
  let X₀ : J → RationalTrajectory := fun r => r.2.val.val.1
  let X₁ : J → RationalTrajectory := fun r => r.2.val.val.2
  have hw (r : J) := hG r.1 r.2.val.val r.2.val.property
  have hr := record_mesh_pair (α := α) (β := β) (X₀ := X₀) (X₁ := X₁)
    hμ hrad hf hσ ha hb hX h hf₀ hm hH hδ hl (fun r => (hw r).1)
    (fun r => (hw r).2.1) (fun r => (hw r).2.2) hε
  filter_upwards [hr] with N hN
  filter_upwards [hN] with j hj
  intro C hC
  dsimp only
  rw [pairMesh_dense hD l₀ l₁ hC]
  exact hj (fun r => C (α r) (X₀ r)) (fun r => C (β r) (X₁ r))

theorem limit_pair_hit [Fintype I] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hf₀ : ∀ x, 0 ≤ f x) (hm : ∀ u v, d*u ≤ d*v → σ u ≤ σ v)
    (hH : 0 ≤ H) (hδ : 0 < δ) (hl : ∀ i, l₀ i < l₁ i)
    (hG : PairWindow l₀ l₁ G δ B H) (hK : ∀ i, IsCompact (G i)) (hε : 0 < ε) :
    ∀ᶠ N : ℕ in atTop, ∀ C : I × Bool → RationalTrajectory → ℝ, (∀ i, Continuous (C i)) →
      (ν : Measure RationalField).real
        (commonHit (pathPairHit G (pairMeshTest (· < ·) l₀ l₁ C N))) ≤
        ((ν : Measure RationalField).prod (ν : Measure RationalField)).real
          (pathPairHit G (pairMeshTest (· ≤ ·) l₀ l₁ C N)) + ε := by
  filter_upwards [record_pair_hit hμ hrad hf hσ ha hb hX h hf₀ hm hH hδ hl hG hε] with N hN
  intro C hC
  refine open_closed_prod_bound hν (commonHit_open (pairMesh_open G l₀ l₁ C N))
    (pairMesh_closed hK l₀ l₁ hC N) hε.le ?_
  filter_upwards [hφ.tendsto_atTop.eventually hN] with j hj
  exact (hj C hC).trans (add_le_add (measureReal_mono (pairMesh_subset G l₀ l₁ C N)) le_rfl)

end FPP3
