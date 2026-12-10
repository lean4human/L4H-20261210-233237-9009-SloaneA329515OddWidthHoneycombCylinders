import Mathlib

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    let Vertex := Bool × ℤ × ℤ
    let edge (i j a b : ℤ) : Prop :=
      (i = a ∧ j = b) ∨ (i = a + 1 ∧ j = b) ∨ (i = a ∧ j = b + 1)
    let honeycomb : SimpleGraph Vertex := {
      Adj := fun u v =>
        (u.1 = false ∧ v.1 = true ∧ edge u.2.1 u.2.2 v.2.1 v.2.2) ∨
        (v.1 = false ∧ u.1 = true ∧ edge v.2.1 v.2.2 u.2.1 u.2.2)
      symm := ⟨fun _ _ h => h.symm⟩
      loopless := ⟨by rintro ⟨b, i, j⟩ h; cases b <;> simp_all⟩
    }
    let shift (k : ℤ) (v : Vertex) : Vertex :=
      (v.1, v.2.1 + ((n : ℤ) + 1) * k, v.2.2 + (n : ℤ) * k)
    let shiftZero (v : Vertex) : shift 0 v = v := by
      rcases v with ⟨b, i, j⟩
      simp [shift]
    let shiftAdd (k l : ℤ) (v : Vertex) : shift l (shift k v) = shift (k + l) v := by
      simp [shift, mul_add, add_assoc]
    let translation : Setoid Vertex := {
      r := fun u v => ∃ k : ℤ, shift k u = v
      iseqv := ⟨fun u => ⟨0, shiftZero u⟩, by
        rintro u v ⟨k, rfl⟩
        exact ⟨-k, by
          rw [shiftAdd]
          simpa using shiftZero u⟩, by
        rintro u v w ⟨k, rfl⟩ ⟨l, rfl⟩
        exact ⟨k + l, (shiftAdd k l u).symm⟩⟩
    }
    let Cylinder := Quotient translation
    let cylinder : SimpleGraph Cylinder := honeycomb.map (Quotient.mk translation)
    let origin : Cylinder := Quotient.mk translation (false, 0, 0)
    let c (m : ℕ) : ℕ := Nat.card {v : Cylinder // cylinder.dist origin v = m}
    let X : PowerSeries ℤ := PowerSeries.X
    (1 - X) ^ 2 * (PowerSeries.mk fun m => (c m : ℤ)) =
      (1 - X) * (1 + 2 * X - PowerSeries.C ((n : ℤ) - 2) * X ^ (2 * n + 1) -
        PowerSeries.C (n : ℤ) * X ^ (2 * n + 2)) + 3 * X ^ 2 - 3 * X ^ (2 * n + 1)
