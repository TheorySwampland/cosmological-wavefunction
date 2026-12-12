module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Energy
public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Wedge

/-!
# The local differential identity

Apply the additive operator f ↦ df − f b with b the logarithmic differential
of the dressed parent energy. Equations (7) and (9) then give (2) for each
tuple of directions.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ}

/-- The differential minus the polynomial times a fixed one-form. -/
def dSubMul (b : OneForm n m) : PolynomialRing n m →+ OneForm n m where
  toFun f j := algebraMap _ _ (MvPolynomial.pderiv j f) - algebraMap _ _ f * b j
  map_zero' := by funext j; simp
  map_add' f g := by
    funext j
    simp only [map_add, add_mul, Pi.add_apply, add_sub_add_comm]

/-- The polynomial identity also holds at the zero polynomial, by additivity. -/
theorem dSubMul_eq (b : OneForm n m) (f : PolynomialRing n m) :
    dSubMul b f = algebraMap _ (EnergyField n m) f • (dlog f - b) := by
  by_cases hf : f = 0
  · simp [hf]
  have hn : algebraMap _ (EnergyField n m) f ≠ 0 :=
    mt IsFractionRing.to_map_eq_zero_iff.mp hf
  funext j
  rw [Pi.smul_apply, smul_eq_mul, Pi.sub_apply, dlog, mul_sub, mul_div_cancel₀ _ hn]
  rfl

theorem dSubMul_self (f : PolynomialRing n m) : dSubMul (dlog f) f = 0 := by
  rw [dSubMul_eq, sub_self, smul_zero]

theorem eval_dSubMul (L : OneForm n m →ₗ[EnergyField n m] EnergyField n m)
    (b : OneForm n m) (f : PolynomialRing n m) :
    L (dSubMul b f) = algebraMap _ (EnergyField n m) f * (L (dlog f) - L b) := by
  rw [dSubMul_eq, map_smul, smul_eq_mul, map_sub]

variable (G : Graph n m) (r : Finset (Fin m)) {σ : Tubing n} (v : Fin n)

/-- Equation (9) as an equality of one-forms in all coordinates. -/
theorem Cover.region_differential (h : Cover σ) :
    let q := smallestTube σ v
    let b := dlog (dressedEnergy G r q)
    dSubMul b (region G r σ v) =
      -(∑ s ∈ children σ q, dSubMul b (dressedEnergy G r s)) -
        ∑ i ∈ exposed σ q, dSubMul b (x i) := by
  dsimp only
  rw [h.region_eq_dressed G r v, map_sub, map_sub, map_sum, map_sum, dSubMul_self, zero_sub]

variable (D : Fin (n + 1) → Coordinate n m)

/-- Only the nonzero region polynomial is cancelled in this calculation. -/
theorem Cover.kappa_region (h : Cover σ) :
    kappa G r σ D v (dlog (region G r σ v)) =
      kappa G r σ D v (dlog (dressedEnergy G r (smallestTube σ v))) := by
  let b := dlog (dressedEnergy G r (smallestTube σ v))
  have hz : kappa G r σ D v (dSubMul b (region G r σ v)) = 0 := by
    rw [h.region_differential G r v, map_sub, map_neg, map_sum, map_sum]
    rw [sum_eq_zero, sum_eq_zero, neg_zero, sub_zero]
    · intro i hi
      have he := h.of_exposed (h.smallest v) hi
      rw [eval_dSubMul, h.kappa_vertex G r D he, sub_self, mul_zero]
    · intro s hs
      rw [eval_dSubMul, h.kappa_child G r D hs, sub_self, mul_zero]
  rw [eval_dSubMul] at hz
  have hn : algebraMap _ (EnergyField n m) (region G r σ v) ≠ 0 :=
    mt IsFractionRing.to_map_eq_zero_iff.mp (region_ne_zero G r σ v)
  exact sub_eq_zero.mp ((mul_eq_zero.mp hz).resolve_left hn)

/-- Local identity (2), before summing over reachable families. -/
theorem Cover.local_identity (h : Cover σ) :
    kappa G r σ D v (dlog (x v)) = kappa G r σ D v (dlog (region G r σ v)) := by
  rw [h.kappa_region G r v D, h.kappa_vertex G r D (i := v) rfl]

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
