module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Family

/-!
# Evaluation of the alternating form

Keep all rows in vertex order. Varying the leading one-form gives a linear
functional, both for a single determinant and for the signed sum over deletions.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ}

/-- Coefficients in all independent variables, including the kinematic coordinates. -/
abbrev OneForm (n m : ℕ) := Coordinate n m → EnergyField n m

variable (G : Graph n m) (r : Finset (Fin m)) (σ : Tubing n)
  (D : Fin (n + 1) → Coordinate n m)

/-- The determinant matrix with a freely chosen first row. -/
def formMatrix (z : OneForm n m) : Matrix (Fin (n + 1)) (Fin (n + 1)) (EnergyField n m) :=
  Matrix.of fun i j =>
    Fin.cases (z (D j)) (fun v =>
      dlog (dressedEnergy G r (smallestTube σ v)) (D j) - dlog (x v) (D j)) i

theorem formMatrix_update (z : OneForm n m) :
    formMatrix G r σ D z =
      (formMatrix G r σ D 0).updateRow 0 (z ∘ D) := by
  ext i j
  cases i using Fin.cases with
  | zero => rw [Matrix.updateRow_self]; rfl
  | succ v => rw [Matrix.updateRow_ne v.succ_ne_zero]; rfl

/-- Evaluate the wedge with a prescribed leading one-form on the tuple D. -/
def wedgeMap : OneForm n m →ₗ[EnergyField n m] EnergyField n m where
  toFun z := (formMatrix G r σ D z).det
  map_add' z w := by
    rw [formMatrix_update, formMatrix_update G r σ D z, formMatrix_update G r σ D w]
    exact Matrix.det_updateRow_add _ _ (z ∘ D) (w ∘ D)
  map_smul' c z := by
    rw [formMatrix_update, formMatrix_update G r σ D z]
    exact Matrix.det_updateRow_smul _ _ c (z ∘ D)

theorem wedgeMap_dlog (f : PolynomialRing n m) :
    wedgeMap G r σ D (dlog f) = wedgeCoefficient G r σ f D := rfl

variable (v : Fin n)

/-- Equation (1) of the manuscript, evaluated after wedging on the left. -/
def kappa : OneForm n m →ₗ[EnergyField n m] EnergyField n m :=
  ∑ A ∈ (children σ (smallestTube σ v)).powerset,
    ((-1 : EnergyField n m) ^ A.card) • wedgeMap G r (σ \ A) D

theorem kappa_apply (z : OneForm n m) :
    kappa G r σ D v z =
      ∑ A ∈ (children σ (smallestTube σ v)).powerset,
        (-1 : EnergyField n m) ^ A.card * wedgeMap G r (σ \ A) D z := by
  simp only [kappa, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]

theorem kappa_dlog (f : PolynomialRing n m) :
    kappa G r σ D v (dlog f) =
      ∑ A ∈ (children σ (smallestTube σ v)).powerset,
        (-1 : EnergyField n m) ^ A.card * wedgeCoefficient G r (σ \ A) f D := by
  simp only [kappa_apply, wedgeMap_dlog]

/-- Pair the two choices for a distinguished child in the powerset. -/
theorem sum_toggle {α K : Type*} [DecidableEq α] [CommRing K]
    {C : Finset α} {s : α} (hs : s ∈ C) (F : Finset α → K)
    (h : ∀ A ⊆ C, s ∉ A → F A = F (insert s A)) :
    ∑ A ∈ C.powerset, (-1 : K) ^ A.card * F A = 0 := by
  rw [← insert_erase hs, sum_powerset_insert (notMem_erase _ _), ← sum_add_distrib]
  refine sum_eq_zero fun A hA => ?_
  have ha := mem_powerset.mp hA
  have hn : s ∉ A := fun hsA => notMem_erase _ _ (ha hsA)
  rw [card_insert_of_notMem hn, pow_succ, h A (Subset.trans ha (erase_subset _ _)) hn]
  simp

variable {σ v} {q s : Tube n} {A : Tubing n}

/-- With the child minus parent form in row zero, deleting the child amounts
to subtracting that row at exactly the vertices originally exposed there. -/
theorem Cover.pair (h : Cover σ) (hq : q ∈ σ) (hs : s ∈ children σ q)
    (hA : A ⊆ children σ q) (hn : s ∉ A) :
    wedgeMap G r (σ \ A) D (dlog (dressedEnergy G r s) - dlog (dressedEnergy G r q)) =
      wedgeMap G r (σ \ insert s A) D
        (dlog (dressedEnergy G r s) - dlog (dressedEnergy G r q)) := by
  let c : Fin (n + 1) → EnergyField n m :=
    Fin.cases 0 fun i => if smallestTube σ i = s then 1 else 0
  apply Matrix.det_eq_of_forall_row_eq_smul_add_const c 0 rfl
  intro i j
  cases i using Fin.cases with
  | zero => simp [c, formMatrix]
  | succ i =>
    simp only [formMatrix, Matrix.of_apply, Fin.cases_succ, Fin.cases_zero, Pi.sub_apply, c,
      h.smallest_delete hq hA, h.smallest_delete hq (insert_subset hs hA)]
    by_cases hi : smallestTube σ i = s
    · simp only [hi, ite_eq_right hn, mem_insert_self, ↓reduceIte, one_mul, sub_add_sub_cancel']
    · simp [hi]

/-- The child half of (7). Pairing works even if the child exposes no vertices. -/
theorem Cover.kappa_child (h : Cover σ) (hs : s ∈ children σ (smallestTube σ v)) :
    kappa G r σ D v (dlog (dressedEnergy G r s)) =
      kappa G r σ D v (dlog (dressedEnergy G r (smallestTube σ v))) := by
  rw [← sub_eq_zero, ← map_sub, kappa_apply]
  exact sum_toggle hs _ fun _ hA hn => h.pair G r D (h.smallest v) hs hA hn

/-- The exposed-vertex half of (7). Each determinant has a repeated row. -/
theorem Cover.kappa_vertex (h : Cover σ) {i : Fin n}
    (hi : smallestTube σ i = smallestTube σ v) :
    kappa G r σ D v (dlog (dressedEnergy G r (smallestTube σ v))) =
      kappa G r σ D v (dlog (x i)) := by
  rw [← sub_eq_zero, ← map_sub, kappa_apply]
  refine sum_eq_zero fun A hA => mul_eq_zero_of_right _ ?_
  have ha := mem_powerset.mp hA
  have hn : smallestTube σ v ∉ A := fun hm => outside_children _ _ (ha hm)
  apply Matrix.det_zero_of_row_eq i.succ_ne_zero
  funext j
  simp only [formMatrix, Matrix.of_apply, Fin.cases_succ, Fin.cases_zero, Pi.sub_apply,
    h.smallest_delete (h.smallest v) ha, hi, ite_eq_right hn]

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
