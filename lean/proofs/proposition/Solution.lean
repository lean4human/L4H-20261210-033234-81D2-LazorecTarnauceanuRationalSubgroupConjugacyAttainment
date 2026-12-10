-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.FiniteGroups.RationalSubgroupConjugacyAttainment

theorem wishpool_solution : wishpool_target_prop := by
  intro a b ha hab
  obtain ⟨W, hW⟩ :=
    D5.S3.FiniteGroups.RationalSubgroupConjugacyAttainment.rational_attainment a b ha hab
  exact ⟨W.Carrier, W.group, W.finite, hW⟩
