module

public import FPP3.Braids.RecordImprovement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Implementing the independent trials along a short-block crossing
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
variable {F : Fin N → RationalField} {Y₀ : Fin N → Ω → RationalField}
    {L : Set BraidPair} {J : Fin N → ℕ} {D₀ : Fin N → ℝ} {w₀ : ℕ → BraidSpace}
variable {S : Finset (Fin N)} {V : RationalField × RationalField}
open IsotropicVariance.Infra.EfronStein
variable {L₁ L₂ : Set BraidPair} {D₁ D₂ : ℝ}
variable {p₁ : ℝ}
variable {R₀ R₁ : ℝ}

def ShortBlocks (τ : ℕ → ℚ) (N : ℕ) : Prop :=
  StrictMono τ ∧ ∀ j < N, τ (j+1)-τ j ∈ Icc (1:ℚ) 2

theorem ShortBlocks.timed (h : ShortBlocks τ N) : TimedBlocks τ N := by
  refine ⟨h.1,fun j hj => ⟨?_,?_⟩⟩
  · exact_mod_cast (h.2 j hj).1
  exact (show (τ (j+1):ℝ)-τ j ≤ 2 by exact_mod_cast (h.2 j hj).2).trans (by norm_num)

def CheapOffers (ν : ProbabilityMeasure RationalField) (B p R : ℝ) : Prop :=
  ∀ a b : ℚ, a < b → b-a ∈ Icc (1:ℚ) 2 →
    ∀ (x y : BraidSpace) (D : ℝ), kinetic ((b:ℝ)-a) x y ≤ B → |D| ≤ B →
    ∀ E : Set BraidSpace, closedBall x R ⊆ E →
      p ≤ (ν : Measure RationalField).real (confinedCrossing E a b x y (D-1))

theorem routeOffer_of_blocks (hX : GlobalEnvelope X) (hτ : ShortBlocks τ N)
    (hg : GoodStarts τ N 0 R₀ B (1/2) X) (hp : CheapOffers ν B p₁ R)
    (hH : H+R ≤ R₁) (hr : 0 ≤ R) (hD : C ≤ N) (hd : C-p₁*N/8 < D)
    (hx : X ∈ ballCrossing (τ 0) (τ N) H C) :
    routeOffer ν τ N (closedBall 0 R₁) {(0,0)} D p₁ 1 X := by
  have he := hτ.1.monotone (Nat.zero_le N)
  obtain ⟨w,hw,hw',hs,ha⟩ := (confinedCrossing_iff hX he).mp hx
  obtain ⟨c,hc,hc'⟩ := block_actions hτ.1 ha hD
  obtain ⟨k,hk⟩ := labelCube_cover zero_lt_one (w (τ 0))
  obtain ⟨ℓ,hℓ⟩ := path_labels hk N
  have hh := hg k ⟨_,by rw [hw,norm_zero],hk⟩ w ℓ hℓ c hc
  obtain ⟨S,hS,h'⟩ := hh.witness
  let v (j : ℕ) := w (τ (min j N))
  have hv (j : ℕ) (hj : j ≤ N) : v j = w (τ j) := by simp [v,hj]
  have hwc (j : ℕ) : v j ∈ closedBall 0 H :=
    hs _ ⟨hτ.1.monotone (Nat.zero_le _),hτ.1.monotone (min_le_right _ _)⟩
  have hR : H ≤ R₁ := (le_add_of_nonneg_right hr).trans hH
  refine ⟨v,c,S,fun j => closedBall_subset_closedBall hR (hwc j),?_,?_,?_,?_,?_⟩
  · rw [hv 0 (Nat.zero_le _),hv N le_rfl,hw,hw']
    rfl
  · linarith only [hc',hd]
  · intro j
    have hl := hτ.1.monotone (Nat.zero_le j.val)
    have hu := hτ.1.monotone (show j.val+1 ≤ N from j.isLt)
    rw [hv _ j.isLt.le,hv _ j.isLt]
    exact (confinedCrossing_iff hX (hτ.1 (Nat.lt_succ_self _)).le).mpr
      ⟨w,rfl,rfl,fun _ hu' => closedBall_subset_closedBall hR
        (hs _ (Icc_subset_Icc hl hu hu')),(hc.1 j)⟩
  · linarith only [hS]
  intro j hj
  rw [hv _ j.isLt.le,hv _ j.isLt]
  refine hp _ _ (hτ.1 (Nat.lt_succ_self _)) (hτ.2 _ j.isLt)
    _ _ _ (h' j hj).1.1 (h' j hj).1.2 _ ?_
  intro y hy
  have hy' := hwc j.val
  rw [hv _ j.isLt.le] at hy'
  exact (dist_triangle y (w (τ j.val)) 0).trans
    ((add_le_add (mem_closedBall.mp hy) (mem_closedBall.mp hy')).trans
      ((add_comm _ _).trans_le hH))

end FPP3
