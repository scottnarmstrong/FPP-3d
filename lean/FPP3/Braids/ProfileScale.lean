module

public import FPP3.Braids.ContinuumRecords
public import IsotropicVariance.Paper.Proofs.Profiles.DyadicTree
public import IsotropicVariance.Paper.Proofs.Profiles.TreeSetting
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential control of point costs on every chord up to the record
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}


def ProfileScale (X : Setting m) (A χ L : ℝ) : Prop :=
  ∀ t ∈ Icc 1 L, IsOs X.P 1 (A*t^χ) (fun ω => |X.TRV t ω - t|)

theorem profileScale_pair (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (x y : Pt m) (hd : dist x y ∈ Icc 1 L) :
    IsOs X.P 1 (A * dist x y ^ χ) (fun ω => |X.passTime ω x y - dist x y|) :=
  isOs_passTime_of_TRV hm (f := fun z => |z - dist x y|) (by fun_prop) x y (h _ hd)

theorem profileScale_upper (hm : 1 ≤ m) (hA : 0 < A) (h : ProfileScale X A χ L)
    (x y : Pt m) (hd : dist x y ∈ Icc 1 L) :
    IsOs X.P 1 (A * dist x y ^ χ) (fun ω => X.passTime ω x y - dist x y) :=
  IsOs.mono (profileScale_pair hm h x y hd) zero_le_one
    (mul_pos hA (rpow_pos_of_pos (zero_lt_one.trans_le hd.1) χ))
    ((aemeasurable_passTime x y).sub_const _) (ae_of_all _ fun _ => le_abs_self _)

open IsotropicVariance.Paper.Proofs IsotropicVariance.Infra.WhiteNoiseProps
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}

theorem profileScale_canonical [StandardBorelSpace (WhiteNoiseConfig (Pt 2))]
    [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hA : 0 < A) (h : FirstCrossing μ (axialError f σ) A χ L) :
    ProfileScale (Bridge.whiteSetting μ hμ _
      (Infra.Example.isLocalDensity_convolutionDensity f hrad hf σ hσ a b ha hb)) A χ L := by
  intro t ht
  have hm := measurable_axialError hf hσ ha hb t
  have hp := zero_lt_one.trans_le ht.1
  refine ⟨(continuous_abs.measurable.comp hm).aemeasurable,?_⟩
  change (∫⁻ ν, ENNReal.ofReal
    (exp ((max |axialError f σ t ν| 0 / (A*t^χ)) ^ (1:ℝ))) ∂μ) ≤ 2
  have hmax (v : ℝ) : max |v| 0 = |v| := max_eq_left (abs_nonneg v)
  simp only [hmax,Real.rpow_one]
  exact (braidMoment_le_iff hm.aemeasurable (axialError_bound f ha hb hp.le)
    (mul_pos hA (rpow_pos_of_pos hp χ))).mp (h.2.2 _ ht)

end FPP3
