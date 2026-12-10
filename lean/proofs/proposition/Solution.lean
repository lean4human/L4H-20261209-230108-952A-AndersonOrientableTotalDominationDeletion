-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Combinatorics.Graph.Domination.AndersonEtAlOrientableDeletionRefutation

open D5.S3.Combinatorics.Graph.Domination

private theorem andersonOrientation_iff {V : Type*} (G : SimpleGraph V)
    (arc : V → V → Prop) :
    AndersonOrientableDeletion.IsOrientation G arc ↔
      AndersonEtAlOrientableDeletionRefutation.IsOrientation G arc := by
  constructor
  · rintro ⟨hEdges, hDirections⟩
    refine ⟨⟨arc, hEdges, ?_⟩, rfl⟩
    intro u v
    have h := hDirections u v
    tauto
  · rintro ⟨o, rfl⟩
    refine ⟨fun u v => o.edge_iff u v, ?_⟩
    intro u v
    have h := @o.asymm u v
    tauto

private theorem andersonUpperTotalDomination_eq {V : Type*} (G : SimpleGraph V) :
    AndersonOrientableDeletion.upperTotalDomination G =
      AndersonEtAlOrientableDeletionRefutation.upperTotalDomination G := by
  simp only [AndersonOrientableDeletion.upperTotalDomination,
    AndersonEtAlOrientableDeletionRefutation.upperTotalDomination, andersonOrientation_iff,
    AndersonOrientableDeletion.IsValid, AndersonEtAlOrientableDeletionRefutation.IsValid,
    AndersonOrientableDeletion.totalDomination,
    AndersonEtAlOrientableDeletionRefutation.totalDomination,
    AndersonOrientableDeletion.TotalDominates,
    AndersonEtAlOrientableDeletionRefutation.TotalDominates]

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, AndersonEtAlOrientableDeletionRefutation.claim,
    andersonUpperTotalDomination_eq] using AndersonEtAlOrientableDeletionRefutation.result
