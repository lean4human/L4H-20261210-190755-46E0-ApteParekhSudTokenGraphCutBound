import Mathlib

open Matrix Finset
open scoped BigOperators

/- Definitions adapted from TrureTuring (Apache-2.0), revision
   5f1bb01d92f79c036c93b564d2a7931573620ef4,
   D5/S3/Combinatorics/Graph/TokenGraph/CutBoundRefutation.lean and
   D5/S3/Combinatorics/Graph/TokenGraphLaplacianRadiusRefutation.lean. -/

/-- The graph of k-element subsets joined by one move along an edge of G. -/
def TokenGraphCutBound.tokenGraph {V : Type*} [DecidableEq V]
    (G : SimpleGraph V) (k : ℕ) : SimpleGraph (Set.powersetCard V k) where
  Adj s t := ∃ u v, s.val \ t.val = {u} ∧ t.val \ s.val = {v} ∧ G.Adj u v
  symm := ⟨by
    rintro s t ⟨u, v, hu, hv, h⟩
    exact ⟨v, u, hv, hu, h.symm⟩⟩
  loopless := ⟨by
    rintro s ⟨u, v, hu, hv, h⟩
    simp at hu⟩

instance TokenGraphCutBound.instTokenGraphDecidableAdj {V : Type*} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj] (k : ℕ) :
    DecidableRel (TokenGraphCutBound.tokenGraph G k).Adj := by
  unfold TokenGraphCutBound.tokenGraph
  infer_instance

/-- An edge crosses the cut if exactly one endpoint belongs to S. -/
def TokenGraphCutBound.crosses {n : ℕ} (S : Finset (Fin n)) : Sym2 (Fin n) → Prop :=
  Sym2.lift ⟨fun u v => (u ∈ S) ≠ (v ∈ S), by
    intro u v
    apply propext
    constructor <;> intro h <;> exact h.symm⟩

/-- On an admissible move the two singleton differences determine unique endpoints.
The token edge inherits the weight of that unordered original edge. -/
noncomputable def TokenGraphCutBound.weightedAdjMatrix {n : ℕ}
    (G : SimpleGraph (Fin n)) (w : Sym2 (Fin n) → ℝ) (k : ℕ) :
    Matrix (Set.powersetCard (Fin n) k) (Set.powersetCard (Fin n) k) ℝ := by
  classical
  exact Matrix.of fun S T =>
    if h : ∃ u v, S.val \ T.val = {u} ∧ T.val \ S.val = {v} ∧ G.Adj u v then
      w (s(h.choose, h.choose_spec.choose))
    else 0

/-- The maximum total weight of crossing edges, counted once per unordered edge. -/
noncomputable def TokenGraphCutBound.weightedMaxCut {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (w : Sym2 (Fin n) → ℝ) : ℝ := by
  classical
  let cuts : Finset (Finset (Fin n)) := Finset.univ
  have hcuts : cuts.Nonempty := ⟨∅, Finset.mem_univ _⟩
  exact cuts.sup' hcuts
    (fun S => ∑ e ∈ G.edgeFinset.filter (fun e => TokenGraphCutBound.crosses S e), w e)

/-- Edge subsets of size at most k whose edges have pairwise disjoint endpoints. -/
noncomputable def TokenGraphCutBound.boundedMatchings {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (k : ℕ) : Finset (Finset (Sym2 (Fin n))) := by
  classical
  exact G.edgeFinset.powerset.filter
    (fun M : Finset (Sym2 (Fin n)) => M.card ≤ k ∧
      (M : Set (Sym2 (Fin n))).Pairwise
        (fun e f => Disjoint (e : Set (Fin n)) (f : Set (Fin n))))

/-- The maximum total weight of a matching using at most k edges. -/
noncomputable def TokenGraphCutBound.weightedMaxMatchingLe {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (w : Sym2 (Fin n) → ℝ) (k : ℕ) : ℝ := by
  classical
  have hmatch : (TokenGraphCutBound.boundedMatchings G k).Nonempty := by
    refine ⟨∅, ?_⟩
    simp [TokenGraphCutBound.boundedMatchings, Set.Pairwise]
  exact (TokenGraphCutBound.boundedMatchings G k).sup' hmatch
    (fun M => ∑ e ∈ M, w e)

/-- The least eigenvalue of a nonempty real Hermitian matrix, with zero as a default. -/
noncomputable def TokenGraphCutBound.lambdaMin {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℝ) : ℝ := by
  classical
  exact if hA : A.IsHermitian then
    if h : (Finset.univ : Finset ι).Nonempty then
      Finset.univ.inf' h hA.eigenvalues else 0
  else 0

/-- Apte, Parekh and Sud, Conjecture 7 (arXiv:2506.03441v2, Appendix D.2).
The total function on unordered pairs only contributes its values on edges of G. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (w : Sym2 (Fin n) → ℝ) (k : ℕ),
    (∀ e ∈ G.edgeFinset, 0 < w e) → 1 ≤ k → k ≤ n / 2 →
      -((TokenGraphCutBound.weightedMaxCut G w +
         TokenGraphCutBound.weightedMaxMatchingLe G w k) / 2) ≤
        TokenGraphCutBound.lambdaMin (TokenGraphCutBound.weightedAdjMatrix G w k)
