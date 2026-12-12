module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Family

/-!
# Energy polynomials and their denominators

The X-coordinate at a vertex detects membership in each tube regardless of
which labelled edges occur in the original incidence sum.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ}

variable (G : Graph n m) (r : Finset (Fin m)) (σ : Tubing n) (v : Fin n)

theorem pderiv_energy (t : Tube n) :
    MvPolynomial.pderiv (.inr (.inl v)) (energy G r t) = if v ∈ t then 1 else 0 := by
  simp [energy, map_sum, MvPolynomial.pderiv_X, Pi.single_apply]

theorem pderiv_dressedEnergy (t : Tube n) :
    MvPolynomial.pderiv (.inr (.inl v)) (dressedEnergy G r t) = if v ∈ t then 1 else 0 := by
  rw [dressedEnergy, map_add, pderiv_energy]
  simp [x, map_sum, MvPolynomial.pderiv_X]

/-- The parent contributes one copy of X_v and none of its children contains v. -/
theorem pderiv_region :
    MvPolynomial.pderiv (.inr (.inl v)) (region G r σ v) = 1 := by
  simp only [region, map_sub, map_sum, pderiv_energy, ite_eq_left (mem_smallest σ v)]
  rw [sum_eq_zero, sub_zero]
  exact fun _ hs => ite_eq_right (child_no_vertex hs)

theorem x_ne_zero : (x v : PolynomialRing n m) ≠ 0 := MvPolynomial.X_ne_zero _

theorem dressedEnergy_ne_zero (t : Tube n) (ht : t.Nonempty) :
    dressedEnergy G r t ≠ 0 := by
  obtain ⟨i, hi⟩ := ht
  intro he
  have h := pderiv_dressedEnergy G r i t
  rw [he, map_zero, ite_eq_left hi] at h
  exact zero_ne_one h

theorem region_ne_zero : region G r σ v ≠ 0 := by
  intro he
  have h := pderiv_region G r σ v
  rw [he, map_zero] at h
  exact zero_ne_one h

variable {σ}

/-- The shift cancels on the disjoint child tubes, leaving precisely the
integration variables of the exposed vertices. This is (8). -/
theorem Cover.region_eq_dressed (h : Cover σ) :
    region G r σ v = dressedEnergy G r (smallestTube σ v) -
      (∑ s ∈ children σ (smallestTube σ v), dressedEnergy G r s) -
      ∑ i ∈ exposed σ (smallestTube σ v), x i := by
  simp only [region, dressedEnergy, sum_add_distrib]
  rw [h.sum_partition (smallestTube σ v) x, add_sub_add_comm, add_sub_cancel_right,
    add_sub_cancel_right]

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
