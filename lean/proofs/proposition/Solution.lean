-- trureturing-ref: be8eb694f6dca314c6079d297ed6aa45725b698a
import Target
import D5.S3.Quantum.Schatten.ZhangLiRankOneProblemThree

theorem wishpool_solution : wishpool_target_prop := by
  intro n G hG ν
  let upstreamNorm : D5.S3.Quantum.Schatten.UINorm n :=
    { N := ν.N
      nonneg := ν.nonneg
      eq_zero_iff := ν.eq_zero_iff
      add_le := ν.add_le
      smul_eq := ν.smul_eq
      unitary_invariant := ν.unitary_invariant }
  exact D5.S3.Quantum.Schatten.ZhangLiRankOneProblemThree.result n G hG upstreamNorm
