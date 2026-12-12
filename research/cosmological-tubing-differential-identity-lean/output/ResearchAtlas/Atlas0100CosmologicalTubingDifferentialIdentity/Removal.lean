module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Family

/-!
# Reachable states and order ideals

The set `τ \ σ` is the ideal of deleted tubes in the ancestor-first order.
Its maximal elements are the inclusion-minimal deleted tubes, called `lastLayer`.
They can be restored in any subset to undo one simultaneous deletion.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ} {τ σ ρ : Tubing n} {v i : Fin n} {s t q : Tube n}

variable {A : Tubing n}

/-- A deleted tube lies below the fixed parent, with all intervening tubes deleted. -/
structure IdealState (τ : Tubing n) (v : Fin n) (σ : Tubing n) : Prop where
  sub : σ ⊆ τ
  below : ∀ ⦃s⦄, s ∈ τ \ σ → s ⊂ smallestTube τ v
  gap : ∀ ⦃s t⦄, s ∈ τ \ σ → t ∈ σ → s ⊂ t → ¬ t ⊂ smallestTube τ v

/-- Maximal elements in the ancestor-first order on deleted tubes. -/
def lastLayer (τ σ : Tubing n) : Tubing n :=
  (τ \ σ).filter fun s => ∀ t ∈ τ \ σ, ¬ t ⊂ s

theorem lastLayer_sub (τ σ : Tubing n) : lastLayer τ σ ⊆ τ \ σ :=
  fun _ hs => (mem_filter.mp hs).1

theorem lastLayer_nonempty (h : σ ⊆ τ) (hne : σ ≠ τ) : (lastLayer τ σ).Nonempty := by
  have hd : (τ \ σ).Nonempty := sdiff_nonempty.mpr fun h' => hne (Subset.antisymm h h')
  obtain ⟨s, hs, hmin⟩ := (τ \ σ).exists_min_image card hd
  exact ⟨s, mem_filter.mpr ⟨hs, fun t ht hts => not_lt_of_ge (hmin t ht) (card_lt_card hts)⟩⟩

theorem IdealState.initial (τ : Tubing n) (v : Fin n) : IdealState τ v τ where
  sub := Subset.refl _
  below _ hs := False.elim ((mem_sdiff.mp hs).2 (mem_sdiff.mp hs).1)
  gap _ _ hs := False.elim ((mem_sdiff.mp hs).2 (mem_sdiff.mp hs).1)

/-- No removal can touch a tube containing the distinguished vertex. -/
theorem IdealState.parent (h : IdealState τ v σ) : smallestTube σ v = smallestTube τ v := by
  apply Subset.antisymm _ (smallest_mono h.sub v)
  intro i hi
  refine mem_filter.mpr ⟨mem_univ _, fun t ht hv => (mem_filter.mp hi).2 t ?_ hv⟩
  by_contra ht'
  exact (h.below (mem_sdiff.mpr ⟨ht, ht'⟩)).2 (smallest_subset ht hv)

theorem IdealState.cover (h : IdealState τ v σ) (hc : Cover τ) : Cover σ where
  covers i := by
    obtain ⟨s, hs, hi⟩ := hc.covers i
    by_cases hs' : s ∈ σ
    · exact ⟨s, hs', hi⟩
    have hq : smallestTube τ v ∈ σ := by
      by_contra hq
      exact (h.below (mem_sdiff.mpr ⟨hc.smallest v, hq⟩)).2 (Subset.refl _)
    exact ⟨_, hq, (h.below (mem_sdiff.mpr ⟨hs, hs'⟩)).1 hi⟩
  nested _ _ hs ht := hc.nested (h.sub hs) (h.sub ht)

/-- Deleting any subset of current children extends the ideal. -/
theorem IdealState.delete (h : IdealState τ v σ)
    (hA : A ⊆ children σ (smallestTube σ v)) : IdealState τ v (σ \ A) := by
  rw [h.parent] at hA
  refine ⟨Subset.trans sdiff_subset h.sub, ?_, ?_⟩
  · intro s hs
    obtain ⟨hsτ, hnot⟩ := mem_sdiff.mp hs
    by_cases hsσ : s ∈ σ
    · have ha : s ∈ A := Classical.byContradiction fun hn => hnot (mem_sdiff.mpr ⟨hsσ, hn⟩)
      exact (child_iff.mp (hA ha)).2.1
    · exact h.below (mem_sdiff.mpr ⟨hsτ, hsσ⟩)
  · intro s t hs ht hst htq
    obtain ⟨hsτ, hnot⟩ := mem_sdiff.mp hs
    have htσ := (mem_sdiff.mp ht).1
    by_cases hsσ : s ∈ σ
    · have ha : s ∈ A := Classical.byContradiction fun hn => hnot (mem_sdiff.mpr ⟨hsσ, hn⟩)
      exact (child_iff.mp (hA ha)).2.2 ⟨t, htσ, hst, htq⟩
    · exact h.gap (mem_sdiff.mpr ⟨hsτ, hsσ⟩) htσ hst htq

theorem IdealState.to_lastLayer (h : IdealState τ v σ)
    (hA : A ⊆ children σ (smallestTube σ v)) : A ⊆ lastLayer τ (σ \ A) := by
  rw [h.parent] at hA
  intro s hs
  obtain ⟨hsσ, hsq, _⟩ := child_iff.mp (hA hs)
  refine mem_filter.mpr ⟨mem_sdiff.mpr ⟨h.sub hsσ, fun h' => (mem_sdiff.mp h').2 hs⟩, ?_⟩
  intro t ht hts
  obtain ⟨htτ, hnot⟩ := mem_sdiff.mp ht
  by_cases htσ : t ∈ σ
  · have ha : t ∈ A := Classical.byContradiction fun hn => hnot (mem_sdiff.mpr ⟨htσ, hn⟩)
    exact child_antichain (hA ha) (hA hs) hts
  · exact h.gap (mem_sdiff.mpr ⟨htτ, htσ⟩) hsσ hts hsq

theorem IdealState.restore (h : IdealState τ v σ) (hA : A ⊆ lastLayer τ σ) :
    IdealState τ v (σ ∪ A) where
  sub := union_subset h.sub (Subset.trans hA (Subset.trans (lastLayer_sub _ _) sdiff_subset))
  below _ hs := h.below (sdiff_subset_sdiff_right τ subset_union_left hs)
  gap s t hs ht hst htq := by
    have hs' : s ∈ τ \ σ := sdiff_subset_sdiff_right τ subset_union_left hs
    rcases mem_union.mp ht with htσ | htA
    · exact h.gap hs' htσ hst htq
    · exact (mem_filter.mp (hA htA)).2 s hs' hst

theorem IdealState.restore_children (h : IdealState τ v σ) (hA : A ⊆ lastLayer τ σ) :
    A ⊆ children (σ ∪ A) (smallestTube (σ ∪ A) v) := by
  rw [(h.restore hA).parent]
  intro s hs
  have hs' := lastLayer_sub _ _ (hA hs)
  refine child_iff.mpr ⟨mem_union_right _ hs, h.below hs', ?_⟩
  rintro ⟨t, ht, hst, htq⟩
  rcases mem_union.mp ht with htσ | htA
  · exact h.gap hs' htσ hst htq
  · exact (mem_filter.mp (hA htA)).2 s hs' hst

theorem IdealState.of_path (h : Relation.ReflTransGen (RemovesChild v) τ σ) :
    IdealState τ v σ := by
  induction h with
  | refl => exact .initial τ v
  | tail _ step ih =>
    obtain ⟨s, hs, rfl⟩ := step
    rw [erase_eq]
    exact ih.delete (singleton_subset_iff.mpr hs)

/-- Undo a single maximal deletion and induct on the number of deleted tubes. -/
theorem IdealState.path (h : IdealState τ v σ) :
    Relation.ReflTransGen (RemovesChild v) τ σ := by
  induction hk : (τ \ σ).card using Nat.strong_induction_on generalizing σ with
  | ind k ih =>
    by_cases he : σ = τ
    · rw [he]
    obtain ⟨s, hs⟩ := lastLayer_nonempty h.sub he
    have hd := lastLayer_sub _ _ hs
    have hr := h.restore (singleton_subset_iff.mpr hs)
    have hc := h.restore_children (singleton_subset_iff.mpr hs)
    rw [union_singleton] at hr hc
    have hlt : (τ \ insert s σ).card < k := by
      rw [sdiff_insert, ← hk]
      exact card_erase_lt_of_mem hd
    exact .tail (ih _ hlt hr rfl)
      ⟨s, singleton_subset_iff.mp hc, (erase_insert (mem_sdiff.mp hd).2).symm⟩

theorem in_removal : σ ∈ removalSet τ v ↔ IdealState τ v σ := by
  constructor
  · exact fun hs => .of_path (mem_filter.mp hs).2
  · exact fun h => mem_filter.mpr ⟨mem_powerset.mpr h.sub, h.path⟩

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
