-- trureturing-ref: eea2037812fedfa25b3b37b1cf7eb0faac439cf4
import Target
import D5.S3.Combinatorics.Graph.Distances.YanRegularMedicoHypercube

open D5.S3.Combinatorics.Graph.Distances.MedicoConvexSubgraph (Median)
open D5.S3.Combinatorics.Graph.Distances.YanRegularMedicoHypercube
  (yan_xie_huang_xu_problem_5_1)
open D5.S3.Combinatorics.Graph.Hypercube (hypercube)

theorem wishpool_solution : wishpool_target_prop := by
  intro V instFinite G r k hconn hk _ hregular hmedicos
  obtain ⟨medicos, hmedico⟩ := hmedicos
  let rootIndex : Fin k := ⟨0, hk⟩
  have hroot : ∃ root : V, ∀ x y, ∃! m, Median G root x y m := by
    refine ⟨medicos rootIndex, ?_⟩
    change RegularKMedianGraph.Medico G (medicos rootIndex)
    exact hmedico rootIndex
  have hcube : hypercube r = RegularKMedianGraph.cube r := by
    ext a b
    change hammingDist a b = 1 ↔ ∃! i : Fin r, a i ≠ b i
    simp only [hammingDist, Finset.card_eq_one_iff_existsUnique,
      Finset.mem_filter, Finset.mem_univ, true_and]
  simpa only [hcube] using yan_xie_huang_xu_problem_5_1 G r hconn hregular hroot
