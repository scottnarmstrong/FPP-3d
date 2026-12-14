module

public import FPP3.Prism.ReferenceMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adjacent increments of a common reference experiment

At the intermediate cutoff splice the innovations. The first
increment uses only the first vector. The second may depend on both
vectors, but its conditional mean is uniformly small.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {D r G : ℝ}

theorem adjacent_spliced_moment {X Y Z : (ι → ℝ) → ℝ} {d : ℝ}
    (S : Set ι) (hX : MemLp X 2 (normalVector ι)) (hY : MemLp Y 2 (normalVector ι))
    (hm : Measurable Y) (hz : Measurable Z)
    (hx : ∀ x y, X (gaussianSplice S x y) = X x)
    (hZ : ∀ x, Z x = (X x + Y x) / √2)
    (h : ∀ x, |∫ y, Y (gaussianSplice S x y) ∂normalVector ι| ≤ d) :
    ((∫ x, X x^2 ∂normalVector ι) + (∫ x, Y x^2 ∂normalVector ι)) / 2 -
      d * (∫ x, |X x| ∂normalVector ι) ≤ ∫ x, Z x^2 ∂normalVector ι := by
  let f := Function.uncurry (gaussianSplice S)
  have hy : MemLp (Y ∘ f) 2 ((normalVector ι).prod (normalVector ι)) :=
    hY.comp_measurePreserving (gaussianSplice_preserving S)
  have hh (z : (ι → ℝ) × (ι → ℝ)) : (Z ∘ f) z = (X z.1 + (Y ∘ f) z) / √2 := by
    simp only [Function.comp_apply,f,Function.uncurry,hZ,hx]
  have he := adjacent_second_moment hX hy (ae_of_all _ hh) (ae_of_all _ h)
  rw [← gaussianSplice_integral S (F := fun x => Y x^2) (hm.pow_const 2),
    ← gaussianSplice_integral S (F := fun x => Z x^2) (hz.pow_const 2)]
  exact he

theorem referenceChange_ignores_earlier (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p S : ℝ)
    (h : G ≤ E) (h' : E ≤ B) (h'' : B ≤ A) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    referenceChange U C p A B E S f σ Q δ W c u t d ν
      (gaussianSplice {i | G < Pt.lon (C i)} x y) =
      referenceChange U C p A B E S f σ Q δ W c u t d ν x := by
  have hh (L : ℝ) (hl : G ≤ L) (hl' : L ≤ A) :
      revealNoise U C p A L ν (gaussianSplice {i | G < Pt.lon (C i)} x y) =
        revealNoise U C p A L ν x := by
    rw [revealNoise,revealNoise]
    congr 1
    funext i
    rw [Pi.mul_apply,Pi.mul_apply]
    by_cases hi : cutIncrement C p A L i = 0
    · simp [hi]
    rw [gaussianSplice_left (show i ∈ {i | G < Pt.lon (C i)}
      from hl.trans_lt (cutIncrement_support hl' hi).1)]
  unfold referenceChange referencePrice
  rw [hh E h (h'.trans h''),hh B (h.trans h') h'']

theorem referenceChange_double (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E G r : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (x : ι → ℝ) :
    referenceChange U C p A B G (√(p*(2*r))) f σ Q δ W c u t d ν x =
      (referenceChange U C p A B E (√(p*r)) f σ Q δ W c u t d ν x +
       referenceChange U C p A E G (√(p*r)) f σ Q δ W c u t d ν x) / √2 := by
  unfold referenceChange
  rw [show p*(2*r) = 2*(p*r) by ring,sqrt_mul (by norm_num),← add_div,
    div_mul_eq_div_div_swap]
  ring

theorem normalVector_first_moment {X : (ι → ℝ) → ℝ} {L m : ℝ}
    (hL : 0 ≤ L) (hf : EuclideanLipSq L X) (hm : |∫ x, X x ∂normalVector ι| ≤ m) :
    (∫ x, |X x| ∂normalVector ι) ≤ 1 + (π/2)^2 * L + m^2 := by
  have hx := euclideanLipSq_memLp hL hf
  have hh := normalVector_variance hL hf
  rw [variance_eq_sub hx] at hh
  simp only [Pi.pow_apply] at hh
  have he := pow_le_pow_left₀ (abs_nonneg _) hm 2
  rw [sq_abs] at he
  have hi := (hx.integrable (by norm_num)).abs
  have hj : Integrable (fun x => 1 + X x^2) (normalVector ι) :=
    (integrable_const _).add hx.integrable_sq
  have hu := integral_mono hi hj fun x => by
    have hs := sq_nonneg (|X x| - 1)
    nlinarith only [hs,sq_abs (X x),abs_nonneg (X x)]
  rw [integral_add (integrable_const _) hx.integrable_sq,integral_const,probReal_univ,one_smul] at hu
  linarith only [hu,hh,he]

end FPP3
