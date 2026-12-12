module

public import ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity.Definition

/-!
# Smallest tubes under simultaneous deletion

The graph enters the argument through a covering laminar family. The changing
rows of the determinant are exactly the vertices whose smallest tube is deleted.
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open Finset
open scoped BigOperators Classical
noncomputable section

variable {n m : ℕ} {τ σ ρ : Tubing n} {v i : Fin n} {s t q : Tube n}

/-- The part of cut compatibility needed by the proof. -/
structure Cover (τ : Tubing n) : Prop where
  covers : ∀ i, ∃ t ∈ τ, i ∈ t
  nested : ∀ ⦃s t⦄, s ∈ τ → t ∈ τ → s ⊆ t ∨ t ⊆ s ∨ Disjoint s t

theorem IsCutTubing.cover {G : Graph n m} {retained : Finset (Fin m)}
    (h : IsCutTubing G retained τ) : Cover τ where
  covers i := ⟨_, h.2.1 i, mem_filter.mpr ⟨mem_univ _, SimpleGraph.Reachable.refl _⟩⟩
  nested s t hs ht := (h.2.2 s hs t ht).imp_right (Or.imp_right And.left)

theorem mem_smallest (τ : Tubing n) (v : Fin n) : v ∈ smallestTube τ v :=
  mem_filter.mpr ⟨mem_univ _, fun _ _ hv => hv⟩

theorem smallest_subset (ht : t ∈ τ) (hv : v ∈ t) : smallestTube τ v ⊆ t :=
  fun _ hi => (mem_filter.mp hi).2 _ ht hv

theorem smallest_mono (h : σ ⊆ τ) (v : Fin n) : smallestTube τ v ⊆ smallestTube σ v :=
  fun _ hi => mem_filter.mpr ⟨mem_univ _, fun t ht hv => (mem_filter.mp hi).2 t (h ht) hv⟩

theorem Cover.chain (h : Cover τ) (hs : s ∈ τ) (ht : t ∈ τ) (hi : i ∈ s) (hj : i ∈ t) :
    s ⊆ t ∨ t ⊆ s := by
  rcases h.nested hs ht with hst | hts | hd
  · exact .inl hst
  · exact .inr hts
  · exact (disjoint_left.mp hd hi hj).elim

theorem Cover.smallest (h : Cover τ) (i : Fin n) : smallestTube τ i ∈ τ := by
  obtain ⟨t, ht, hi⟩ := h.covers i
  obtain ⟨s, hs, hmin⟩ := (τ.filter (i ∈ ·)).exists_min_image card
    ⟨t, mem_filter.mpr ⟨ht, hi⟩⟩
  obtain ⟨hsτ, his⟩ := mem_filter.mp hs
  have he : smallestTube τ i = s := by
    apply Subset.antisymm (smallest_subset hsτ his)
    intro j hj
    refine mem_filter.mpr ⟨mem_univ _, fun u hu hiu => ?_⟩
    rcases h.chain hsτ hu his hiu with hsu | hus
    · exact hsu hj
    · by_contra hju
      have hlt := (ssubset_iff_of_subset hus).mpr ⟨j, hj, hju⟩
      exact (not_lt_of_ge (hmin u (mem_filter.mpr ⟨hu, hiu⟩))) (card_lt_card hlt)
  exact he.symm ▸ hsτ

theorem child_iff : s ∈ children τ q ↔ s ∈ τ ∧ s ⊂ q ∧ ¬ ∃ t ∈ τ, s ⊂ t ∧ t ⊂ q :=
  mem_filter

theorem children_sub (τ : Tubing n) (q : Tube n) : children τ q ⊆ τ :=
  fun _ hs => (child_iff.mp hs).1

theorem child_no_vertex (hs : s ∈ children τ (smallestTube τ v)) : v ∉ s := by
  obtain ⟨h, hsq, _⟩ := child_iff.mp hs
  exact fun hv => hsq.2 (smallest_subset h hv)

theorem child_antichain (hs : s ∈ children τ q) (ht : t ∈ children τ q) : ¬ s ⊂ t :=
  fun hst => (child_iff.mp hs).2.2
    ⟨t, (child_iff.mp ht).1, hst, (child_iff.mp ht).2.1⟩

theorem Cover.disjoint_children (h : Cover τ) (q : Tube n) :
    (↑(children τ q) : Set (Tube n)).PairwiseDisjoint id := by
  intro s hs t ht hne
  rcases h.nested (children_sub _ _ hs) (children_sub _ _ ht) with hst | hts | hd
  · exact (child_antichain hs ht (Finset.ssubset_iff_subset_ne.mpr ⟨hst, hne⟩)).elim
  · exact (child_antichain ht hs (Finset.ssubset_iff_subset_ne.mpr ⟨hts, hne.symm⟩)).elim
  · exact hd

/-- Any proper subtube lies below a maximal one. -/
theorem below_child (hs : s ∈ τ) (hsq : s ⊂ q) : ∃ t ∈ children τ q, s ⊆ t := by
  obtain ⟨t, ht, hmax⟩ := (τ.filter fun t => s ⊆ t ∧ t ⊂ q).exists_max_image card
    ⟨s, mem_filter.mpr ⟨hs, Subset.refl _, hsq⟩⟩
  obtain ⟨htτ, hst, htq⟩ := mem_filter.mp ht
  refine ⟨t, child_iff.mpr ⟨htτ, htq, ?_⟩, hst⟩
  rintro ⟨u, hu, htu, huq⟩
  exact (not_lt_of_ge (hmax u (mem_filter.mpr ⟨hu, Subset.trans hst htu.1, huq⟩)))
    (card_lt_card htu)

/-- Vertices exposed at the given tube, in the terminology of the manuscript. -/
def exposed (τ : Tubing n) (q : Tube n) : Tube n :=
  q \ (children τ q).biUnion id

theorem Cover.of_exposed (h : Cover τ) (hq : q ∈ τ) (hi : i ∈ exposed τ q) :
    smallestTube τ i = q := by
  obtain ⟨hiq, hnot⟩ := mem_sdiff.mp hi
  by_contra hne
  obtain ⟨s, hs, his⟩ := below_child (h.smallest i)
    (Finset.ssubset_iff_subset_ne.mpr ⟨smallest_subset hq hiq, hne⟩)
  exact hnot (mem_biUnion.mpr ⟨s, hs, his (mem_smallest τ i)⟩)

theorem Cover.sum_partition (h : Cover τ) (q : Tube n) {M : Type*} [AddCommMonoid M]
    (f : Fin n → M) :
    ∑ i ∈ q, f i = (∑ i ∈ exposed τ q, f i) + ∑ s ∈ children τ q, ∑ i ∈ s, f i := by
  have hsub : (children τ q).biUnion id ⊆ q := by
    intro i hi
    obtain ⟨s, hs, hi⟩ := mem_biUnion.mp hi
    exact (child_iff.mp hs).2.1.1 hi
  rw [← sum_sdiff hsub, sum_biUnion (h.disjoint_children q)]
  rfl

theorem outside_children (τ : Tubing n) (q : Tube n) : q ∉ children τ q :=
  fun h => (child_iff.mp h).2.1.2 (Subset.refl _)

theorem Cover.delete (h : Cover τ) (hq : q ∈ τ) {A : Tubing n} (hA : A ⊆ children τ q) :
    Cover (τ \ A) where
  covers i := by
    obtain ⟨s, hs, hi⟩ := h.covers i
    by_cases ha : s ∈ A
    · exact ⟨q, mem_sdiff.mpr ⟨hq, fun hq' => outside_children τ q (hA hq')⟩,
        (child_iff.mp (hA ha)).2.1.1 hi⟩
    · exact ⟨s, mem_sdiff.mpr ⟨hs, ha⟩, hi⟩
  nested _ _ hs ht := h.nested (mem_sdiff.mp hs).1 (mem_sdiff.mp ht).1

/-- A deleted child loses just its exposed block to its parent. -/
theorem Cover.smallest_delete (h : Cover τ) (hq : q ∈ τ) {A : Tubing n}
    (hA : A ⊆ children τ q) (i : Fin n) :
    smallestTube (τ \ A) i = if smallestTube τ i ∈ A then q else smallestTube τ i := by
  by_cases ha : smallestTube τ i ∈ A
  · rw [ite_eq_left ha]
    obtain ⟨_, hsq, hgap⟩ := child_iff.mp (hA ha)
    have hi := hsq.1 (mem_smallest τ i)
    have hq' : q ∈ τ \ A := mem_sdiff.mpr ⟨hq, fun hq' => outside_children τ q (hA hq')⟩
    have hmin := smallest_subset hq' hi
    by_contra hne
    have hu := mem_sdiff.mp ((h.delete hq hA).smallest i)
    have hsu : smallestTube τ i ⊂ smallestTube (τ \ A) i :=
      Finset.ssubset_iff_subset_ne.mpr ⟨smallest_mono sdiff_subset i, fun e => hu.2 (e ▸ ha)⟩
    exact hgap ⟨_, hu.1, hsu, Finset.ssubset_iff_subset_ne.mpr ⟨hmin, hne⟩⟩
  · rw [ite_eq_right ha]
    exact Subset.antisymm
      (smallest_subset (mem_sdiff.mpr ⟨h.smallest i, ha⟩) (mem_smallest τ i))
      (smallest_mono sdiff_subset i)

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
