import Mathlib.Combinatorics.SimpleGraph.Basic
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.Data.Set.Card

universe u

/-- The forbidden set `ω_α(G)` from the paper. -/
def KhaefiSeiedaliRegular.omega {G : Type u} [Group G] (α : G ≃* G) : Set G :=
  Set.range (fun g : G => α (g⁻¹) * g)

/-- The admissible elements satisfying `α(g) = g⁻¹`. -/
def KhaefiSeiedaliRegular.Omega {G : Type u} [Group G] (α : G ≃* G) : Set G :=
  {g : G | α g = g⁻¹} \ KhaefiSeiedaliRegular.omega α

/-- The right coset `Hx`. -/
def KhaefiSeiedaliRegular.rightCoset {G : Type u} [Group G]
    (H : Subgroup G) (x : G) : Set G :=
  {y | ∃ h : G, h ∈ H ∧ h * x = y}

/-- Existence of an admissible connection set making `H` an `(a,b)`-regular set. -/
def KhaefiSeiedaliRegular.isRegular {G : Type u} [Group G]
    (α : G ≃* G) (H : Subgroup G) (a b : ℕ) : Prop :=
  ∃ S : Set G,
    (Disjoint S (KhaefiSeiedaliRegular.omega α) ∧
      Set.image α S = {g : G | g⁻¹ ∈ S}) ∧
      let Γ := SimpleGraph.fromRel (fun g h : G => α (g⁻¹) * h ∈ S)
      let degreeInH := fun v : G => {w : G | w ∈ H ∧ Γ.Adj v w}.ncard
      (∀ v ∈ H, degreeInH v = a) ∧ (∀ v ∉ H, degreeInH v = b)

/-- Khaefi–Seiedali, arXiv:2611.00893v1, second closing Problem, p. 12. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type u) [Fintype G] [Group G] (α : G ≃* G),
    Function.Involutive α →
    ∀ H : Subgroup G,
      (H : Set G) ≠ Set.univ →
      (∀ h ∈ H, α h ∈ H) →
      (∃ W : Subgroup G, ∀ g : G, g ∈ W ↔ g ∈ KhaefiSeiedaliRegular.omega α) →
      ∀ a b : ℕ,
        KhaefiSeiedaliRegular.isRegular α H a b ↔
          a ≤ ((H : Set G) \ KhaefiSeiedaliRegular.omega α).ncard ∧
          (∀ x ∉ H, b ≤ (KhaefiSeiedaliRegular.rightCoset H x \
            KhaefiSeiedaliRegular.omega α).ncard) ∧
          (a % 2 = 0 ∨ Nonempty (Set.inter (H : Set G) (KhaefiSeiedaliRegular.Omega α))) ∧
          (b % 2 = 0 ∨ KhaefiSeiedaliRegular.isRegular α H 0 1)
