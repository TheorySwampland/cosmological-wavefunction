module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Removal
public import Mathlib.Data.Nat.Choose.Sum

/-!
# Cancellation of the alternating sum

Regroup by the final tubing, retaining the set of tubes deleted in the last
simultaneous step. This works for arbitrary weights on tubings.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ} {τ σ ρ : Tubing n} {v i : Fin n} {s t q : Tube n}

variable {K : Type*} [CommRing K]

/-- The last step is equivalent to choosing any subset of the final maximal deletions. -/
theorem regroup (τ : Tubing n) (v : Fin n) (F : Tubing n → Tubing n → K) :
    (∑ σ ∈ removalSet τ v, ∑ A ∈ (children σ (smallestTube σ v)).powerset, F (σ \ A) A) =
      ∑ ρ ∈ removalSet τ v, ∑ A ∈ (lastLayer τ ρ).powerset, F ρ A := by
  rw [sum_sigma' (σ := fun _ => Tubing n), sum_sigma' (σ := fun _ => Tubing n)]
  refine sum_bij' (fun p _ => ⟨p.1 \ p.2, p.2⟩) (fun p _ => ⟨p.1 ∪ p.2, p.2⟩)
    ?_ ?_ ?_ ?_ (fun _ _ => rfl)
  · rintro ⟨σ, A⟩ hp
    obtain ⟨hσ, hA⟩ := mem_sigma.mp hp
    have h := in_removal.mp hσ
    have ha := mem_powerset.mp hA
    exact mem_sigma.mpr ⟨in_removal.mpr (h.delete ha), mem_powerset.mpr (h.to_lastLayer ha)⟩
  · rintro ⟨ρ, A⟩ hp
    obtain ⟨hρ, hA⟩ := mem_sigma.mp hp
    have h := in_removal.mp hρ
    have ha := mem_powerset.mp hA
    exact mem_sigma.mpr ⟨in_removal.mpr (h.restore ha), mem_powerset.mpr (h.restore_children ha)⟩
  · rintro ⟨σ, A⟩ hp
    have ha : A ⊆ σ :=
      Subset.trans (mem_powerset.mp (mem_sigma.mp hp).2) (children_sub _ _)
    change (⟨σ \ A ∪ A, A⟩ : Σ _ : Tubing n, Tubing n) = ⟨σ, A⟩
    rw [sdiff_union_of_subset ha]
  · rintro ⟨ρ, A⟩ hp
    have ha : A ⊆ τ \ ρ :=
      Subset.trans (mem_powerset.mp (mem_sigma.mp hp).2) (lastLayer_sub _ _)
    have hd : Disjoint ρ A := disjoint_left.mpr fun _ hs ht => (mem_sdiff.mp (ha ht)).2 hs
    change (⟨(ρ ∪ A) \ A, A⟩ : Σ _ : Tubing n, Tubing n) = ⟨ρ, A⟩
    rw [union_sdiff_cancel_right hd]

/-- Inclusion-exclusion holds before making any assumptions on the weights. -/
theorem cancel_removal (τ : Tubing n) (v : Fin n) (F : Tubing n → K) :
    (∑ σ ∈ removalSet τ v, ∑ A ∈ (children σ (smallestTube σ v)).powerset,
      (-1 : K) ^ A.card * F (σ \ A)) = F τ := by
  rw [regroup τ v (fun ρ A => (-1 : K) ^ A.card * F ρ)]
  rw [sum_eq_single_of_mem τ (in_removal.mpr (.initial τ v))]
  · simp [lastLayer]
  · intro ρ hρ hne
    have hl := lastLayer_nonempty (in_removal.mp hρ).sub hne
    have hzero : (∑ A ∈ (lastLayer τ ρ).powerset, (-1 : K) ^ A.card) = 0 := by
      simpa only [Int.cast_sum, Int.cast_pow, Int.cast_neg, Int.cast_one, Int.cast_zero] using
        congrArg (fun x : ℤ => (x : K)) (sum_powerset_neg_one_pow_card_of_nonempty hl)
    rw [← sum_mul, hzero, zero_mul]

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
