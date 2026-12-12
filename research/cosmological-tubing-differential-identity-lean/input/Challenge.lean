module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Definition

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open scoped BigOperators

/-- Atlas 100, the full rational form identity in Capuano–Ferro–Łukowski–Palazio,
equation (52). The inner subset is deleted simultaneously from the current
children. Its cardinality is the difference in tube counts. -/
theorem canonical_tubing_identity {n m : ℕ} (G : Graph n m)
    (hG : (adjacency G Finset.univ).Connected) (retained : Finset (Fin m))
    (τ : Tubing n) (hτ : IsCutTubing G retained τ) (v : Fin n)
    (directions : Fin (n + 1) → Coordinate n m) :
    wedgeCoefficient G retained τ (x v) directions =
      ∑ σ ∈ removalSet τ v,
        ∑ deleted ∈ (children σ (smallestTube σ v)).powerset,
          (-1 : EnergyField n m) ^ deleted.card *
            wedgeCoefficient G retained (σ \ deleted) (region G retained σ v) directions := by
  sorry

end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
