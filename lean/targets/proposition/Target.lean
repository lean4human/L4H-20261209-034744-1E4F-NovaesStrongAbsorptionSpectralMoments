import Mathlib.MeasureTheory.Constructions.Pi
import Mathlib.MeasureTheory.Measure.WithDensity
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Analysis.SpecialFunctions.Exp

open MeasureTheory
open scoped BigOperators

/-- The unnormalized finite-channel density in shifted inverse-delay coordinates.
The sample contains the shifted inverse delay rates and their auxiliary variables. -/
noncomputable def novaesSpectralWeight (M : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  if (∀ i, 0 ≤ p.1 i) ∧ (∀ j, 0 ≤ p.2 j ∧ p.2 j ≤ γ) then
    Real.exp (-(M : ℝ) * (∑ i, p.1 i + ∑ j, p.2 j)) *
      (∏ i, ∏ j, if i < j then (p.1 i - p.1 j) ^ 2 * (p.2 i - p.2 j) ^ 2 else 1) *
      ∏ i, ∏ j, (γ + p.1 i - p.2 j)
  else 0

/-- The normalized joint law of the shifted inverse rates and auxiliary variables. -/
noncomputable def novaesSpectralLaw (M : ℕ) (γ : ℝ) :
    Measure ((Fin M → ℝ) × (Fin M → ℝ)) :=
  let μ := volume.withDensity (fun p => ENNReal.ofReal (novaesSpectralWeight M γ p))
  (μ Set.univ)⁻¹ • μ

/-- The normalized trace of the nth matrix power as a sum over proper delay times. -/
noncomputable def novaesNormalizedTracePower (M n : ℕ) (γ : ℝ)
    (p : (Fin M → ℝ) × (Fin M → ℝ)) : ℝ :=
  (M : ℝ)⁻¹ * ∑ i, (1 / (γ + p.1 i)) ^ n

/-- Novaes, arXiv:2305.18235v1, Eq. (54), in the finite-channel unitary model. -/
def wishpool_target_prop : Prop :=
  ∀ M : ℕ, 1 ≤ M → ∀ n : ℕ, 1 ≤ n →
    ∃ C γ₀ : ℝ, 0 < γ₀ ∧ ∀ γ : ℝ, γ₀ ≤ γ →
      |(∫ p, novaesNormalizedTracePower M n γ p ∂(novaesSpectralLaw M γ)) -
        (1 / γ ^ n - n / γ ^ (n + 1) + (n : ℝ) ^ 2 / γ ^ (n + 2) -
          (n + 1) * (n * (5 * n - 2) * (M : ℝ) ^ 2 + n * (n + 2)) /
            (6 * (M : ℝ) ^ 2 * γ ^ (n + 3)))| ≤ C / γ ^ (n + 4)
