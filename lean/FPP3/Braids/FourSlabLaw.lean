module

public import FPP3.Braids.PanelLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A two-piece affine shift coupled identically outside its support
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


def panelCuts (a u b : ℚ) : ℕ → ℚ
  | 0 => 0
  | 1 => a
  | 2 => u
  | 3 => b
  | _ => 1

theorem panelCuts_mono (ha : 0 ≤ a) (hu : a ≤ u) (hub : u ≤ b) (hb : b ≤ 1) :
    Monotone (panelCuts a u b) := by
  apply monotone_nat_of_le_succ
  intro n
  match n with
  | 0 => exact ha
  | 1 => exact hu
  | 2 => exact hub
  | 3 => exact hb
  | n+4 => exact le_rfl

theorem panel_disjoint (hτ : Monotone τ) (N : ℕ) :
    Pairwise (Function.onFun Disjoint fun j : Fin N => Ioo (τ j.val:ℝ) (τ (j.val+1):ℝ)) := by
  intro i j hij
  have he (i j : Fin N) (hij : i < j) : (τ (i.val+1):ℝ) ≤ τ j.val := by
    exact_mod_cast hτ (show i.val+1 ≤ j.val from hij)
  apply disjoint_left.mpr
  intro z hz hz'
  rcases lt_or_gt_of_ne hij with h | h
  · exact hz.2.not_ge ((he i j h).trans hz'.1.le)
  · exact hz'.2.not_ge ((he j i h).trans hz.1.le)

def middleShifts (p₁ p₂ : BraidSpace) : Fin 4 → BraidSpace :=
  fun i => if i = 1 then p₁ else if i = 2 then p₂ else 0

def FourSlabRelation (a u b : ℚ) (p₁ q₁ p₂ q₂ : BraidSpace) (X Y : RationalField) : Prop :=
  restrictRational 0 a X = restrictRational 0 a Y ∧
  restrictRational a u (affineRational p₁ q₁ X) = restrictRational a u Y ∧
  restrictRational u b (affineRational p₂ q₂ X) = restrictRational u b Y ∧
  restrictRational b 1 X = restrictRational b 1 Y

theorem four_slab_law (hν : PerturbationLaw ν) (ha : 0 ≤ a) (hu : a ≤ u)
    (hub : u ≤ b) (hb : b ≤ 1) (p₁ q₁ p₂ q₂ : BraidSpace) :
    ∃ R : Measure (RationalField × RationalField),
      MeasurePreserving Prod.fst R (ν : Measure RationalField) ∧
      MeasurePreserving Prod.snd R (ν : Measure RationalField) ∧
      ∀ᵐ z ∂R, FourSlabRelation a u b p₁ q₁ p₂ q₂ z.1 z.2 := by
  obtain ⟨R,hr,hr',hh⟩ := affinePanel_coupling hν
    (panel_disjoint (panelCuts_mono ha hu hub hb) 4)
    (middleShifts p₁ p₂) (middleShifts q₁ q₂)
  refine ⟨R,hr,hr',?_⟩
  filter_upwards [hh] with z hz
  have h₀ : restrictRational ((0:ℚ):ℝ) a (affineRational 0 0 z.1) =
      restrictRational ((0:ℚ):ℝ) a z.2 := hz 0
  have h₃ : restrictRational b ((1:ℚ):ℝ) (affineRational 0 0 z.1) =
      restrictRational b ((1:ℚ):ℝ) z.2 := hz 3
  rw [affineRational_origin,Rat.cast_zero] at h₀
  rw [affineRational_origin,Rat.cast_one] at h₃
  exact ⟨h₀,hz 1,hz 2,h₃⟩

end FPP3
