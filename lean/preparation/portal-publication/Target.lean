import Mathlib

/-- Each undirected edge is represented by exactly one arc. -/
def AndersonOrientableDeletion.IsOrientation {V : Type*}
    (G : SimpleGraph V) (arc : V → V → Prop) : Prop :=
  (∀ u v, G.Adj u v ↔ arc u v ∨ arc v u) ∧
    (∀ u v, arc u v → ¬ arc v u)

/-- Every vertex has an incoming arc. -/
def AndersonOrientableDeletion.IsValid {V : Type*} (arc : V → V → Prop) : Prop :=
  ∀ v, ∃ u, arc u v

/-- Every vertex has an in-neighbor in S, including vertices in S. -/
def AndersonOrientableDeletion.TotalDominates {V : Type*}
    (arc : V → V → Prop) (S : Set V) : Prop :=
  ∀ v, ∃ u ∈ S, arc u v

/-- The minimum size of a total dominating set in a valid finite orientation. -/
noncomputable def AndersonOrientableDeletion.totalDomination {V : Type*}
    (arc : V → V → Prop) : ℕ :=
  sInf {n | ∃ S : Set V, AndersonOrientableDeletion.TotalDominates arc S ∧ S.ncard = n}

/-- The maximum total domination number over the valid orientations of a finite graph. -/
noncomputable def AndersonOrientableDeletion.upperTotalDomination {V : Type*}
    (G : SimpleGraph V) : ℕ :=
  sSup {n | ∃ arc : V → V → Prop,
    AndersonOrientableDeletion.IsOrientation G arc ∧
      AndersonOrientableDeletion.IsValid arc ∧
      AndersonOrientableDeletion.totalDomination arc = n}

/-- Anderson et al., Conjecture 2.7, arXiv:2311.16307v1, p. 7. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Finite V] (G : SimpleGraph V) (v : V),
    let H := G.induce {u | u ≠ v}
    G.Connected → ¬ G.IsAcyclic → H.Connected → ¬ H.IsAcyclic →
      AndersonOrientableDeletion.upperTotalDomination G ≤
        AndersonOrientableDeletion.upperTotalDomination H + 1
