module

public import FPP3.Prism.ExposureCut
public import FPP3.Prism.Reference

/-!
# Prices and changes in the reference experiment

The initial mean and the record are fixed. The same innovation
vector is used for every cutoff. The normalized change has a
separate scale parameter so the two-strip identity is exact.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

noncomputable def referencePrice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) : ℝ :=
  priceProfile U (cutRight C p B) f σ Q δ W c u t d (revealNoise U C p A B ν x)

noncomputable def referenceChange (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E S : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) : ℝ :=
  (referencePrice U C p A E f σ Q δ W c u t d ν x -
    referencePrice U C p A B f σ Q δ W c u t d ν x) / S

theorem referencePrice_self (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    referencePrice U C p A A f σ Q δ W c u t d ν x =
      priceProfile U (cutRight C p A) f σ Q δ W c u t d ν := by
  rw [referencePrice,revealNoise_self]

theorem referencePrice_add (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    referencePrice U C p A E f σ Q δ W c u t d ν x =
      referencePrice U C p B E f σ Q δ W c u t d (revealNoise U C p A B ν x) x := by
  rw [referencePrice,referencePrice,revealNoise_add]

theorem referenceChange_restart (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E S : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x : ι → ℝ) :
    referenceChange U C p A B E S f σ Q δ W c u t d ν x =
      referenceChange U C p B B E S f σ Q δ W c u t d (revealNoise U C p A B ν x) x := by
  rw [referenceChange,referenceChange,referencePrice_self,referencePrice_add U C p A B E]
  rfl

theorem referenceChange_splice (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p S : ℝ) (h : E ≤ B) (h' : B ≤ A)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2))
    (x y : ι → ℝ) :
    referenceChange U C p A B E S f σ Q δ W c u t d ν
      (gaussianSplice {i | B < Pt.lon (C i)} x y) =
      referenceChange U C p B B E S f σ Q δ W c u t d (revealNoise U C p A B ν x) y := by
  rw [referenceChange,referenceChange,referencePrice_self]
  unfold referencePrice
  rw [← revealNoise_splice U C p h h',← revealNoise_splice U C p le_rfl h',revealNoise_self]

theorem measurable_referencePrice (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (Function.uncurry (referencePrice U C p A B f σ Q δ W c u t d)) :=
  (measurable_priceProfile hf hσ ha hb U (cutRight C p B) Q δ W c u t d).comp
    (measurable_revealNoise U C p A B)

theorem measurable_referenceChange (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A B E S Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (Function.uncurry (referenceChange U C p A B E S f σ Q δ W c u t d)) :=
  ((measurable_referencePrice hf hσ ha hb U C p A E Q δ W c u t d).sub
    (measurable_referencePrice hf hσ ha hb U C p A B Q δ W c u t d)).div_const _

end FPP3
