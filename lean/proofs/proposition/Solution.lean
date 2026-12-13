-- trureturing-ref: 657c60ed3d4145cbc9e75b23309688ace212bad2
import Target
import D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation

open Matrix Finset
open scoped BigOperators
open D5.S3.Combinatorics.Graph.TokenGraphLaplacianRadiusRefutation (tokenGraph)
open D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation
  (maxCut maxMatchingLe claim result)

private theorem unitCut_le {n : ℕ} (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] :
    TokenGraphCutBound.weightedMaxCut G (fun _ => 1) ≤ (maxCut G : ℝ) := by
  classical
  unfold TokenGraphCutBound.weightedMaxCut
  apply Finset.sup'_le
  intro S _
  have hs :
      (G.edgeFinset.filter
        (fun e => D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation.crosses S e)).card ≤
        maxCut G := by
    unfold maxCut
    exact Finset.le_sup
      (s := (Finset.univ : Finset (Finset (Fin n))))
      (f := fun T => (G.edgeFinset.filter
        (fun e => D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation.crosses T e)).card)
      (Finset.mem_univ S)
  have hsR :
      ((G.edgeFinset.filter
        (fun e => D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation.crosses S e)).card : ℝ) ≤
        (maxCut G : ℝ) := by exact_mod_cast hs
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one,
    TokenGraphCutBound.crosses]
  change ((G.edgeFinset.filter
    (fun e => D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation.crosses S e)).card : ℝ) ≤
      (maxCut G : ℝ)
  exact hsR

private theorem unitMatch_le {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (k : ℕ) :
    TokenGraphCutBound.weightedMaxMatchingLe G (fun _ => 1) k ≤
      (maxMatchingLe G k : ℝ) := by
  classical
  unfold TokenGraphCutBound.weightedMaxMatchingLe
  apply Finset.sup'_le
  intro M hM
  have hM' : M ∈ G.edgeFinset.powerset.filter
      (fun M : Finset (Sym2 (Fin n)) => M.card ≤ k ∧
        (M : Set (Sym2 (Fin n))).Pairwise
          (fun e f => Disjoint (e : Set (Fin n)) (f : Set (Fin n)))) := by
    simpa only [TokenGraphCutBound.boundedMatchings] using hM
  have hs : M.card ≤ maxMatchingLe G k := by
    unfold maxMatchingLe
    exact Finset.le_sup hM'
  have hsR : (M.card : ℝ) ≤ (maxMatchingLe G k : ℝ) := by exact_mod_cast hs
  simpa only [Finset.sum_const, nsmul_eq_mul, mul_one] using hsR

private theorem unitMatrix {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (k : ℕ) :
    TokenGraphCutBound.weightedAdjMatrix G (fun _ => 1) k =
      (tokenGraph G k).adjMatrix ℝ := by
  classical
  ext S T
  simp [TokenGraphCutBound.weightedAdjMatrix, SimpleGraph.adjMatrix, tokenGraph]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply result
  intro n G inst k hk hkn
  let _ : DecidableRel G.Adj := inst
  have hw : ∀ e ∈ G.edgeFinset, 0 < (1 : ℝ) := by simp
  have hh := h n G (fun _ => (1 : ℝ)) k hw hk hkn
  rw [unitMatrix] at hh
  change -((TokenGraphCutBound.weightedMaxCut G (fun _ => 1) +
    TokenGraphCutBound.weightedMaxMatchingLe G (fun _ => 1) k) / 2) ≤
      D5.S3.Combinatorics.Graph.TokenGraph.CutBoundRefutation.lambdaMin
        ((tokenGraph G k).adjMatrix ℝ) at hh
  have hc := unitCut_le G
  have hm := unitMatch_le G k
  linarith
