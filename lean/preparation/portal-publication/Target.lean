import Mathlib

/-!
Definitions adapted from TrureTuring (Apache-2.0) at revision 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5.
The factor set is the finite set of distinct blocks with a natural starting
position. In the alphabet Bool, true denotes 1.
-/

open Filter GenContFract
open scoped BigOperators

/-- The contiguous block of length n starting at i. -/
def SturmianPalindromicLength.wordFactor {A : Type*} (u : ℕ → A) (n i : ℕ) : Fin n → A :=
  fun k => u (i + k)

/-- All distinct length-n factors of a one-sided infinite word. -/
noncomputable def SturmianPalindromicLength.wordFactorSet {A : Type*} [Fintype A]
    (u : ℕ → A) (n : ℕ) : Finset (Fin n → A) := by
  classical
  exact Finset.univ.filter fun w => ∃ i, w = SturmianPalindromicLength.wordFactor u n i

/-- The number of ones in the block of length n starting at i. -/
def SturmianPalindromicLength.factorTrueCount (u : ℕ → Bool) (i n : ℕ) : ℤ :=
  ∑ k ∈ Finset.range n, if u (i + k) then 1 else 0

/-- Every positive-index partial quotient exists and belongs to {1, …, B}. -/
def SturmianPalindromicLength.BoundedPartialQuotients (α : ℝ) (B : ℕ) : Prop :=
  ∀ k : ℕ, ∃ a : ℕ, 1 ≤ a ∧ a ≤ B ∧
    (GenContFract.of α).s.get? k = some (⟨1, (a : ℝ)⟩ : Pair ℝ)

/-- A factorization into exactly k nonempty palindromes. -/
def SturmianPalindromicLength.PalFactors {A : Type*} (w : List A) (k : ℕ) : Prop :=
  ∃ ps : List (List A), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ List.Palindrome p

/-- The minimum number of nonempty palindrome factors. -/
noncomputable def SturmianPalindromicLength.PL {A : Type*} (w : List A) : ℕ := by
  classical
  have he : ∃ k, SturmianPalindromicLength.PalFactors w k := by
    refine ⟨w.length, w.map (fun a => [a]), ?_, by simp, ?_⟩
    · induction w with
      | nil => rfl
      | cons a w ih => simpa using congrArg (List.cons a) ih
    · intro p hp
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
      exact ⟨by simp, List.Palindrome.singleton a⟩
  exact Nat.find he

/-- The largest palindromic length over the nonempty length-n factor set. -/
noncomputable def SturmianPalindromicLength.maxFactorPalindromicLength (u : ℕ → Bool)
    (n : ℕ) : ℕ :=
  (SturmianPalindromicLength.wordFactorSet u n).sup
    fun v => SturmianPalindromicLength.PL (List.ofFn v)

open SturmianPalindromicLength in
/-- Ambrož and Pelantová, arXiv:1808.08879v1, Conjecture 6. -/
def wishpool_target_prop : Prop :=
  ∀ (u : ℕ → Bool) (α : ℝ) (B : ℕ),
    (∀ n : ℕ, (wordFactorSet u n).card = n + 1) →
    Tendsto (fun n : ℕ => (factorTrueCount u 0 n : ℝ) / (n : ℝ)) atTop (nhds α) →
    BoundedPartialQuotients α B →
    (0 : EReal) <
      limsup (fun n : ℕ =>
        (((maxFactorPalindromicLength u n : ℝ) / Real.log (n : ℝ)) : EReal)) atTop
