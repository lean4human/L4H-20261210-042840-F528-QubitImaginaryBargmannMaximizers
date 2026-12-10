-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Information.BargmannImaginaryMaximizers

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop,
    BargmannImaginaryMaximizersTarget.invariant, BargmannImaginaryMaximizersTarget.tau,
    BargmannImaginaryMaximizersTarget.representative,
    D5.S3.Quantum.Information.BargmannImaginaryMaximizers.claim,
    D5.S3.Quantum.Information.BargmannImaginaryMaximizers.bargmann,
    D5.S3.Quantum.Information.BargmannImaginaryMaximizers.tau,
    D5.S3.Quantum.Information.BargmannImaginaryMaximizers.maximizer]
    using D5.S3.Quantum.Information.BargmannImaginaryMaximizers.result
