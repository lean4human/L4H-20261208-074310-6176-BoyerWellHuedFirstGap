-- trureturing-ref: 0df1cb3a6635a0965c8f659a18e9ed68d84e67a8
import Target
import D5.S3.Combinatorics.Graph.Products.BoyerWellHuedFirstGap

theorem wishpool_solution : wishpool_target_prop := by
  intro a₁ j hj h_upper
  have h_bound : j + 2 ≤ a₁ := by omega
  obtain ⟨V, finiteV, G, a, _, connected, first, second, sequence⟩ :=
    D5.S3.Combinatorics.Graph.Products.BoyerWellHuedFirstGap.result a₁ j hj h_bound
  exact ⟨V, finiteV, G, a, connected, first, second, sequence⟩
