-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.Entanglement.HiguchiSudbery.HS4Assembly

open scoped BigOperators
open D5.S3.Quantum.Entanglement.HiguchiSudbery
open D5.S3.Quantum.Information.PartialTraceMutualInformation
open D5.S3.Quantum.PureState.PureStateHandshake

open private normPair_star purity_ge_one totalPurity_trace
  from D5.S3.Quantum.Entanglement.HiguchiSudbery.HS4Assembly

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro targetCutIndex hExists
  rcases hExists with ⟨z, hUnit, hMixed⟩
  let mixed : Matrix (Fin 4) (Fin 4) ℂ := Matrix.diagonal (fun _ => (1 : ℂ) / 4)
  have hCut (cut : Fin 3) : cutMatrix z cut = mixed := by
    ext r s : 1
    have hEntry :
        (∑ b : Fin 4, z (cutIndex cut r b) * star (z (cutIndex cut s b))) =
          if r = s then (1 : ℂ) / 4 else 0 :=
      (hMixed cut r s).1
    simpa [cutMatrix, partialTraceRight, rankOneDensity, Matrix.vecMulVec,
      cutFlatten, mixed, Matrix.diagonal] using hEntry
  have hTrace : ((mixed ^ 2).trace).re = (1 : ℝ) / 4 := by
    change ((Matrix.diagonal (fun _ : Fin 4 => (1 : ℂ) / 4) ^ 2).trace).re = _
    rw [Matrix.diagonal_pow, Matrix.trace_diagonal]
    change (∑ _ : Fin 4, ((1 : ℂ) / 4) ^ 2).re = _
    norm_num [Fin.sum_univ_succ, pow_two, Complex.add_re, Complex.mul_re,
      Complex.div_re, Complex.div_im, Complex.normSq_apply]
  have hNormPair := congrArg Complex.re (normPair_star z)
  simp only [dotProduct, Pi.star_apply, Complex.star_def, Complex.mul_conj,
    ← Complex.ofReal_sum, Complex.ofReal_re, hUnit] at hNormPair
  have hPurity : 1 ≤ ∑ cut : Fin 3, ((cutMatrix z cut) ^ 2).trace.re := by
    simpa only [totalPurity_trace] using purity_ge_one z hNormPair.symm
  simp only [hCut, hTrace] at hPurity
  norm_num [Fin.sum_univ_succ] at hPurity
