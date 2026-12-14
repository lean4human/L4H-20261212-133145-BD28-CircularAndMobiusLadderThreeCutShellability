-- trureturing-ref: 1c5fcd13fc7d041dd64ee6ff2bb9a69d4f4085b6
import Target
import D5.S3.Combinatorics.Graph.LadderCut.LadderCut3Shelling

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn twisted
  change (BipartiteLadder.sourceCut3 n hn twisted).IsPureShellableOfRank (2 * n - 3)
  exact BipartiteLadder.sourceCut3_shellable n hn twisted
