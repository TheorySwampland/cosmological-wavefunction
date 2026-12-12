module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Cancellation
public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Differential

/-!
# Atlas 100

Inclusion-exclusion with a common leading one-form recovers the initial
determinant. The local identity supplies the region form at each current tubing.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open scoped BigOperators

/-- Equation (3) evaluated with an arbitrary leading form, in the original vertex order. -/
theorem sum_kappa {n m : ℕ} (G : Graph n m) (retained : Finset (Fin m))
    (τ : Tubing n) (v : Fin n) (directions : Fin (n + 1) → Coordinate n m) (z : OneForm n m) :
    (∑ σ ∈ removalSet τ v, kappa G retained σ directions v z) =
      wedgeMap G retained τ directions z := by
  simp only [kappa_apply]
  exact cancel_removal τ v (fun ρ => wedgeMap G retained ρ directions z)

-- Preserve the challenge binder hG verbatim. The cut components already
-- supply a cover, so the proof does not require ambient connectivity.
set_option linter.unusedVariables false in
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
  rw [← wedgeMap_dlog, ← sum_kappa G retained τ v]
  refine Finset.sum_congr rfl fun σ hσ => ?_
  have h := (in_removal.mp hσ).cover hτ.cover
  rw [h.local_identity G retained v directions, kappa_dlog]

end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
