import Mathlib

open Finset Polynomial

/-- A forward edge along the common edge or one of the four-cycle pages. -/
def RatherBookRootTarget.pageForward (n : ℕ) (u v : Fin (2 * n + 2)) : Prop :=
  (u.val = 0 ∧ v.val = 1) ∨ ∃ i : Fin n,
    (u.val = 1 ∧ v.val = 2 * i.val + 2) ∨
    (u.val = 2 * i.val + 2 ∧ v.val = 2 * i.val + 3) ∨
    (u.val = 2 * i.val + 3 ∧ v.val = 0)

/-- The shared-edge book with n copies of C₄, with two shared vertices. -/
def RatherBookRootTarget.bookGraph (n : ℕ) : SimpleGraph (Fin (2 * n + 2)) where
  Adj u v := RatherBookRootTarget.pageForward n u v ∨ RatherBookRootTarget.pageForward n v u
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨by
    intro v h
    have hn : ¬ RatherBookRootTarget.pageForward n v v := by
      rintro (⟨h0, h1⟩ | ⟨i, hi⟩)
      · omega
      · rcases hi with ⟨h0, h1⟩ | ⟨h0, h1⟩ | ⟨h0, h1⟩ <;> omega
    exact h.elim hn hn⟩

/-- All ordinary dominating vertex subsets, each counted once. -/
noncomputable def RatherBookRootTarget.domSets {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) : Finset (Finset V) := by
  classical
  exact univ.powerset.filter (fun S => ∀ v, v ∈ S ∨ ∃ w ∈ S, G.Adj v w)

/-- The ordinary domination polynomial with real coefficients. -/
noncomputable def RatherBookRootTarget.dominationPolynomial {V : Type*} [Fintype V]
    [DecidableEq V] (G : SimpleGraph V) : ℝ[X] :=
  ∑ S ∈ RatherBookRootTarget.domSets G, (X : ℝ[X]) ^ S.card

/-- Exactly one double real root at zero and two distinct nonzero simple real roots. -/
def RatherBookRootTarget.FourRealRoots (p : ℝ[X]) (a b : ℝ) : Prop :=
  a ≠ 0 ∧ b ≠ 0 ∧ a ≠ b ∧
  p.IsRoot 0 ∧ p.IsRoot a ∧ p.IsRoot b ∧
  p.rootMultiplicity 0 = 2 ∧ p.rootMultiplicity a = 1 ∧ p.rootMultiplicity b = 1 ∧
  ∀ r : ℝ, p.IsRoot r ↔ r = 0 ∨ r = a ∨ r = b

/-- Rather, arXiv:2604.08998v2, Conjecture 5.4, for every positive n. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (Even n → ∃ a b : ℝ,
      a < -2 ∧ -(1 / 2 : ℝ) < b ∧ b < 0 ∧
      RatherBookRootTarget.FourRealRoots
        (RatherBookRootTarget.dominationPolynomial (RatherBookRootTarget.bookGraph n)) a b) ∧
    (Odd n → ∃ a b : ℝ,
      -(1 / 2 : ℝ) < a ∧ a < 0 ∧ -(1 / 2 : ℝ) < b ∧ b < 0 ∧
      RatherBookRootTarget.FourRealRoots
        (RatherBookRootTarget.dominationPolynomial (RatherBookRootTarget.bookGraph n)) a b)
