-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.Domination.RatherBookRootRefutation

open Finset Polynomial
open D5.S3.Combinatorics.Graph.DominatingSetAverage
open D5.S3.Combinatorics.Graph.Domination.RatherBookRootRefutation

private theorem ratherBookDomSets_eq {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : RatherBookRootTarget.domSets G = domSets G := by
  classical
  ext S
  rw [RatherBookRootTarget.domSets, Finset.mem_filter, mem_domSets]
  constructor
  · intro h
    exact h.2
  · intro h
    exact ⟨Finset.mem_powerset.mpr (Finset.subset_univ S), h⟩

private theorem ratherBookPolynomial_eq (n : ℕ) :
    RatherBookRootTarget.dominationPolynomial (RatherBookRootTarget.bookGraph n) =
      dominationPolynomial (bookGraph n) := by
  have hgraph : RatherBookRootTarget.bookGraph n = bookGraph n := rfl
  unfold RatherBookRootTarget.dominationPolynomial dominationPolynomial
  rw [hgraph, ratherBookDomSets_eq]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Combinatorics.Graph.Domination.RatherBookRootRefutation.result
  simpa only [wishpool_target_prop, claim, ratherBookPolynomial_eq,
    RatherBookRootTarget.FourRealRoots, FourRealRoots] using h
