module

public import Mathlib.Algebra.MvPolynomial.PDeriv
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.RingTheory.Localization.FractionRing

/-!
# Cut-tubing differential form

The cut tubings of Atlas 100 index rational logarithmic forms on the original edge
and vertex coordinates. Each exterior coefficient is a determinant of logarithmic derivatives.
See [Capuano et al., equations (7), (27) and (52)](https://arxiv.org/abs/2505.14609v2).
-/

@[expose] public section
namespace ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity

open scoped BigOperators
open Finset
noncomputable section

variable {n m : ℕ}

/-- The two endpoints of each labelled edge of a finite loopless multigraph.
All uses of the endpoints below are symmetric in their order. -/
structure Graph (n m : ℕ) where
  /-- First endpoint of each edge label. -/
  left : Fin m → Fin n
  /-- Second endpoint of each edge label. -/
  right : Fin m → Fin n
  /-- The two endpoints of every edge are distinct. -/
  loopless : ∀ e, left e ≠ right e

/-- Undirected adjacency of the spanning graph on the retained edge labels.
This simple graph is used for connectivity and compatibility only. -/
def adjacency (G : Graph n m) (retained : Finset (Fin m)) : SimpleGraph (Fin n) :=
  SimpleGraph.fromRel fun u v => ∃ e ∈ retained, G.left e = u ∧ G.right e = v

/-- With a fixed retained edge set, every tube is induced and therefore specified
by its vertices. Its labelled edge set is recovered by `tubeEdges`. -/
abbrev Tube (n : ℕ) : Type := Finset (Fin n)

/-- A finite family of distinct tubes in the same spanning edge-deletion graph. -/
abbrev Tubing (n : ℕ) : Type := Finset (Tube n)

open scoped Classical in
/-- Connected induced tubes, with every connected component present as a root.
Incomparable tubes must be disjoint and separated by the retained adjacency.
These are the cut tubings of Atlas 100, "Cut tubings", clauses 1–2. -/
def IsCutTubing (G : Graph n m) (retained : Finset (Fin m)) (τ : Tubing n) : Prop :=
  let A : SimpleGraph (Fin n) := adjacency G retained
  (∀ t ∈ τ, (A.induce (t : Set (Fin n))).Connected) ∧
    (∀ v, (univ.filter fun w => A.Reachable v w) ∈ τ) ∧
    (∀ s ∈ τ, ∀ t ∈ τ, s ⊆ t ∨ t ⊆ s ∨
      (Disjoint s t ∧ ∀ u ∈ s, ∀ w ∈ t, ¬ A.Adj u w))

open scoped Classical in
/-- The tubes containing `v` form a nonempty finite chain. Their intersection
is its least member, denoted by q in Atlas 100, clause 3. -/
def smallestTube (τ : Tubing n) (v : Fin n) : Tube n :=
  univ.filter fun u => ∀ t ∈ τ, v ∈ t → u ∈ t

open scoped Classical in
/-- Immediate children are the maximal proper subtubes in the current family. -/
def children (τ : Tubing n) (t : Tube n) : Tubing n :=
  τ.filter fun s => s ⊂ t ∧ ¬ ∃ w ∈ τ, s ⊂ w ∧ w ⊂ t

/-- Atlas 100, clause 4: one removal erases only the selected child and keeps
all of its descendants. -/
def RemovesChild (v : Fin n) (σ ρ : Tubing n) : Prop :=
  ∃ s ∈ children σ (smallestTube σ v), ρ = σ.erase s

open scoped Classical in
/-- The reflexive transitive closure of one removal, counted as a set of
reachable families. Every family on a removal path is a subset of its start. -/
def removalSet (τ : Tubing n) (v : Fin n) : Finset (Tubing n) :=
  τ.powerset.filter fun σ => Relation.ReflTransGen (RemovesChild v) τ σ

/-- Labelled edges internal to this induced tube after the cut. -/
def tubeEdges (G : Graph n m) (retained : Finset (Fin m)) (t : Tube n) : Finset (Fin m) :=
  retained.filter fun e => G.left e ∈ t ∧ G.right e ∈ t

/-- The three independent coordinate families are x, X and Y, in that order. -/
abbrev Coordinate (n m : ℕ) : Type := Fin n ⊕ (Fin n ⊕ Fin m)

/-- Complex polynomial ring on all independent vertex and edge coordinates. -/
abbrev PolynomialRing (n m : ℕ) : Type := MvPolynomial (Coordinate n m) ℂ

/-- Field of rational coefficients for the differential forms on the energy coordinates. -/
abbrev EnergyField (n m : ℕ) : Type := FractionRing (PolynomialRing n m)

/-- The independent integration variable at a vertex. -/
def x (v : Fin n) : PolynomialRing n m := MvPolynomial.X (.inl v)

/-- Equation (7) restricted to the Atlas loopless graphs. The outer incidence
sum uses the original labelled edges. A missing internal edge appears at both
of its endpoints and thus contributes twice. -/
def energy (G : Graph n m) (retained : Finset (Fin m)) (t : Tube n) : PolynomialRing n m :=
  ∑ v ∈ t, (MvPolynomial.X (.inr (.inl v)) +
    ∑ e ∈ (univ \ tubeEdges G retained t).filter (fun e => G.left e = v ∨ G.right e = v),
      MvPolynomial.X (.inr (.inr e)))

/-- The dressed energy adds the independent x-coordinate of each vertex. -/
def dressedEnergy (G : Graph n m) (retained : Finset (Fin m)) (t : Tube n) :
    PolynomialRing n m :=
  energy G retained t + ∑ v ∈ t, x v

/-- Region variable R, evaluated using the immediate children in the
current family and the same original graph throughout. -/
def region (G : Graph n m) (retained : Finset (Fin m)) (σ : Tubing n) (v : Fin n) :
    PolynomialRing n m :=
  let t : Tube n := smallestTube σ v
  energy G retained t - ∑ s ∈ children σ t, energy G retained s

/-- A coordinate of the full logarithmic differential of a polynomial.
The quotient lives in ℂ(x,X,Y); every polynomial used as a denominator
in the conjecture has a vertex variable with nonzero coefficient. -/
def dlog (f : PolynomialRing n m) (j : Coordinate n m) : EnergyField n m :=
  algebraMap _ _ (MvPolynomial.pderiv j f) / algebraMap _ _ f

/-- Evaluate dlog(first) ∧ μ̂ on an ordered list of coordinate directions.
The determinant puts the first form in row zero and the forms
dlog(dressed energy / xᵢ) in the subsequent rows, in vertex order. -/
def wedgeCoefficient (G : Graph n m) (retained : Finset (Fin m)) (τ : Tubing n)
    (first : PolynomialRing n m) (directions : Fin (n + 1) → Coordinate n m) :
    EnergyField n m :=
  Matrix.det (Matrix.of fun i j =>
    Fin.cases (dlog first (directions j)) (fun v =>
      dlog (dressedEnergy G retained (smallestTube τ v)) (directions j) -
        dlog (x v) (directions j)) i)

end
end ResearchAtlas.Atlas0100CosmologicalTubingDifferentialIdentity
