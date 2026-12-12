import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Energy

/-!
Additional checks on the unchanged problem definitions. The solution does
not import this file, and these checks do not use the main theorem.
-/

namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Audit

open Finset
open scoped Classical
noncomputable section

variable {n m : ℕ}

/-- Each missing edge label contributes once per endpoint in the vertex set. -/
theorem edge_coefficient (G : Graph n m) (r : Finset (Fin m)) (t : Tube n) (e : Fin m) :
    MvPolynomial.pderiv (.inr (.inr e)) (energy G r t) =
      if e ∈ tubeEdges G r t then 0 else
        (if G.left e ∈ t then 1 else 0) + (if G.right e ∈ t then 1 else 0) := by
  by_cases he : e ∈ tubeEdges G r t
  · simp [energy, map_sum, MvPolynomial.pderiv_X, Pi.single_apply, he]
  simp [energy, map_sum, MvPolynomial.pderiv_X, Pi.single_apply, he, -sum_boole]
  rw [← sum_ite_eq t (G.left e) (fun _ => (1 : PolynomialRing n m)),
      ← sum_ite_eq t (G.right e) (fun _ => (1 : PolynomialRing n m)), ← sum_add_distrib]
  refine sum_congr rfl fun i _ => ?_
  by_cases hi : G.left e = i
  · subst i
    simp [(G.loopless e).symm]
  · simp [hi]

/-- All actual denominators, even with different current and final families. -/
theorem denominator (G : Graph n m) (r : Finset (Fin m)) (σ ρ : Tubing n) (v i : Fin n) :
    algebraMap _ (EnergyField n m) (x i : PolynomialRing n m) ≠ 0 ∧
    algebraMap _ (EnergyField n m) (dressedEnergy G r (smallestTube ρ i)) ≠ 0 ∧
    algebraMap _ (EnergyField n m) (region G r σ v) ≠ 0 := by
  simp only [ne_eq, IsFractionRing.to_map_eq_zero_iff]
  exact ⟨x_ne_zero i, dressedEnergy_ne_zero G r _ ⟨i, mem_smallest ρ i⟩, region_ne_zero G r σ v⟩

/-- The loopless graph with one vertex and no edges. -/
def point : Graph 1 0 := ⟨Fin.elim0, Fin.elim0, fun e => Fin.elim0 e⟩

/-- The ordered pair of directions for x₀ and X₀. -/
def mixed : Fin (1 + 1) → Coordinate 1 0 :=
  Fin.cases (.inl 0) (fun _ => .inr (.inl 0))

/-- A valid graph and tubing with a nonzero (x,X) coefficient. -/
theorem nonzero_minor :
    (adjacency point univ).Connected ∧ IsCutTubing point ∅ {univ} ∧
    wedgeCoefficient point ∅ {univ} (x 0) mixed ≠ 0 := by
  refine ⟨.of_subsingleton, ⟨?_, ?_, ?_⟩, ?_⟩
  · intro t ht
    obtain rfl := mem_singleton.mp ht
    let _ : Nonempty (↑(univ : Tube 1) : Set (Fin 1)) := ⟨⟨0, mem_univ _⟩⟩
    exact .of_subsingleton
  · intro v
    refine mem_singleton.mpr (eq_univ_of_forall fun w => mem_filter.mpr ⟨mem_univ _, ?_⟩)
    rw [Subsingleton.elim w v]
  · intro s hs t ht
    rw [mem_singleton.mp hs, mem_singleton.mp ht]
    exact .inl (Subset.refl _)
  · rw [wedgeCoefficient, Matrix.det_fin_two]
    simp only [Matrix.of_apply, ← Fin.succ_zero_eq_one, mixed, Fin.cases_zero, Fin.cases_succ]
    simp [dlog, pderiv_dressedEnergy, mem_smallest, x, MvPolynomial.pderiv_X]
    exact dressedEnergy_ne_zero point ∅ _ ⟨0, mem_smallest _ 0⟩

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Audit

open ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Audit
#print axioms edge_coefficient
#print axioms denominator
#print axioms nonzero_minor
