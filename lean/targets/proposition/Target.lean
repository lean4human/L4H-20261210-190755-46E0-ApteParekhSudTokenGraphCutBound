import Mathlib

open Matrix Finset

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

/-- The maximum number of crossing edges over all vertex cuts. -/
noncomputable def TokenGraphCutBound.maxCut {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] : ℕ := by
  classical
  exact (Finset.univ : Finset (Finset (Fin n))).sup
    (fun S => (G.edgeFinset.filter (fun e => TokenGraphCutBound.crosses S e)).card)

/-- The maximum size of a matching with at most k edges. -/
noncomputable def TokenGraphCutBound.maxMatchingLe {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (k : ℕ) : ℕ := by
  classical
  exact (G.edgeFinset.powerset.filter
    (fun M : Finset (Sym2 (Fin n)) => M.card ≤ k ∧
      (M : Set (Sym2 (Fin n))).Pairwise
        (fun e f => Disjoint (e : Set (Fin n)) (f : Set (Fin n))))).sup (fun M => M.card)

/-- The least eigenvalue of a nonempty real Hermitian matrix, with zero as a default. -/
noncomputable def TokenGraphCutBound.lambdaMin {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Matrix ι ι ℝ) : ℝ := by
  classical
  exact if hA : A.IsHermitian then
    if h : (Finset.univ : Finset ι).Nonempty then
      Finset.univ.inf' h hA.eigenvalues else 0
  else 0

/-- Apte, Parekh and Sud, Conjecture 7 for graphs with unit edge weights. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (k : ℕ),
    1 ≤ k → k ≤ n / 2 →
      -(((TokenGraphCutBound.maxCut G : ℝ) + (TokenGraphCutBound.maxMatchingLe G k : ℝ)) / 2) ≤
        TokenGraphCutBound.lambdaMin ((TokenGraphCutBound.tokenGraph G k).adjMatrix ℝ)
