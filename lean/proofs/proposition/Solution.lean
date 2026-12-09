-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.FiniteGroups.GeneralizedCayley.SubgroupRegularSet

open D5.S3.FiniteGroups.GeneralizedCayley

theorem wishpool_solution : wishpool_target_prop := by
  intro G _ _ α hα H hProper hInvariant _ a b
  have criterion := classification_lmin α hα H hProper hInvariant a b
  rw [le_Lmin_iff (α := α) hProper b] at criterion
  exact criterion
