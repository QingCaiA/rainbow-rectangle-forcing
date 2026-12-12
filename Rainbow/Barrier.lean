import Rainbow.Holes
import Mathlib.Data.Fintype.Sum

/-! Deleting all supported pairs can cost only a constant times b².
    Even before deletion, high richness cannot force an odd clique. -/
noncomputable section
open Finset
namespace Rainbow.Routes.Barrier
open Book
open scoped Classical

variable {V : Type*} [LinearOrder V] [DecidableEq V] {X Y S : Finset V} {x y z : V} {b n : ℕ}

noncomputable def tint (X Y : Finset V) (x y : V) : V ⊕ V :=
  if x ∈ X ∧ y ∈ Y then .inr y else
  if y ∈ X ∧ x ∈ Y then .inr x else
  if x ∈ Y ∧ y ∉ Y then .inl y else
  if y ∈ Y ∧ x ∉ Y then .inl x else .inl (min x y)

def cut (X Y : Finset V) (x y : V) := x ∈ X ∧ y ∈ Y ∨ x ∈ Y ∧ y ∈ X

theorem symmetric (dis : Disjoint X Y) (x y : V) : tint X Y x y = tint X Y y x := by
  have a : x ∈ X → x ∈ Y → False := fun hx hy => disjoint_left.mp dis hx hy
  unfold tint
  rw [min_comm y x]
  split_ifs <;> first | rfl | tauto

private theorem support (X Y : Finset V) (x z : V) :
    tint X Y x z = .inl x ∨ tint X Y x z = .inr x ∨
    (tint X Y x z = .inl z ∧ (z ∈ Y → x ∈ Y)) ∨
    (tint X Y x z = .inr z ∧ x ∈ X ∧ z ∈ Y) := by
  unfold tint
  have e : min x z = x ∨ min x z = z := min_choice x z
  split_ifs <;> simp only [Sum.inl.injEq,Sum.inr.injEq] <;> tauto

theorem only_cross (h : Rich (tint X Y) 4 x y) : cut X Y x y := by
  let F : Finset (V ⊕ V) := {.inl x,.inr x,.inl y,.inr y}
  have le : F.card ≤ 4 := by
    apply le_trans (card_insert_le _ _)
    apply Nat.succ_le_succ
    apply le_trans (card_insert_le _ _)
    apply Nat.succ_le_succ
    exact (card_insert_le _ _).trans (by simp)
  obtain ⟨z,_,_,ne,u,v⟩ := h F le
  simp only [F,mem_insert,mem_singleton,not_or] at u v
  rcases support X Y x z with i|i|⟨i,ix⟩|⟨i,ix,iy⟩
  · exact (u.1 i).elim
  · exact (u.2.1 i).elim
  · rcases support X Y y z with j|j|⟨j,_⟩|⟨_,jx,jy⟩
    · exact (v.2.2.1 j).elim
    · exact (v.2.2.2 j).elim
    · exact (ne (i.trans j.symm)).elim
    exact .inr ⟨ix jy,jx⟩
  rcases support X Y y z with j|j|⟨_,jy⟩|⟨j,_⟩
  · exact (v.2.2.1 j).elim
  · exact (v.2.2.2 j).elim
  · exact .inl ⟨ix,jy iy⟩
  exact (ne (i.trans j.symm)).elim

theorem no_triangle (dis : Disjoint X Y)
    (xy : Rich (tint X Y) 4 x y) (yz : Rich (tint X Y) 4 y z)
    (zx : Rich (tint X Y) 4 z x) : False := by
  have a : x ∈ X → x ∈ Y → False := fun hx hy => disjoint_left.mp dis hx hy
  have b' : y ∈ X → y ∈ Y → False := fun hx hy => disjoint_left.mp dis hx hy
  have c : z ∈ X → z ∈ Y → False := fun hx hy => disjoint_left.mp dis hx hy
  have i := only_cross xy
  have j := only_cross yz
  have k := only_cross zx
  unfold cut at *
  tauto

private theorem caps (dis : Disjoint X Y) (pos : 1 ≤ X.card)
    (sq : S.card ≤ X.card^2) :
    Caps (tint X Y) S (Y.image Sum.inr) X.card S.card := by
  have basic (i : V ⊕ V) :
      pairs (tint X Y) S {i} ⊆
        ({Sum.elim id id i} ×ˢ S) ∪ (S ×ˢ {Sum.elim id id i}) := by
    rintro ⟨x,y⟩ h
    obtain ⟨sx,sy,_,k⟩ := mem_pairs.mp h
    rw [mem_singleton] at k
    subst i
    rcases support X Y x y with e|e|⟨e,_⟩|⟨e,_⟩ <;> simp [e,sx,sy]
  refine ⟨symmetric dis,pos,sq,?_,?_⟩
  · intro i
    exact (card_le_card (basic i)).trans ((card_union_le _ _).trans (by simp [two_mul]))
  intro i hi
  obtain ⟨j,_,rfl⟩ := mem_image.mp hi
  have small : pairs (tint X Y) S {.inr j} ⊆ ({j} ×ˢ X) ∪ (X ×ˢ {j}) := by
    rintro ⟨x,y⟩ h
    obtain ⟨_,_,_,e⟩ := mem_pairs.mp h
    simp only [mem_singleton,tint] at e
    simp only [mem_union,mem_product,mem_singleton]
    split_ifs at e <;> simp only [Sum.inr.injEq] at e <;> first | contradiction | tauto
  exact (card_le_card small).trans ((card_union_le _ _).trans (by simp [two_mul]))

theorem obstruction (sx : X ⊆ S) (sy : Y ⊆ S) (dis : Disjoint X Y)
    (pos : 1 ≤ X.card) (sq : S.card ≤ X.card^2) :
    Caps (tint X Y) S (Y.image Sum.inr) X.card S.card ∧
    2*X.card*Y.card ≤ mass (tint X Y) S (Y.image Sum.inr) ∧
    volume S (cut X Y) ≤ 2*X.card*Y.card ∧
    ∀ x y, ¬ (Rich (tint X Y) 4 x y ∧ ¬ cut X Y x y) := by
  refine ⟨caps dis pos sq,?_,?_,fun _ _ h => h.2 (only_cross h.1)⟩
  · apply le_trans _ (across (symmetric dis) sx sy dis _)
    rw [mul_assoc]
    apply Nat.mul_le_mul_left
    apply below
    intro x hx
    apply card_le_card
    intro y hy
    exact mem_nbr.mpr ⟨hy,fun e => disjoint_left.mp dis (e ▸ hx) hy,
      by rw [tint,if_pos ⟨hx,hy⟩]; exact mem_image_of_mem _ hy⟩
  have step (x : V) (_ : x ∈ S) :
      count S (cut X Y x) ≤ (if x ∈ X then Y.card else 0) + (if x ∈ Y then X.card else 0) := by
    by_cases hx : x ∈ X
    · have u := disjoint_left.mp dis hx
      rw [if_pos hx,if_neg u,add_zero]
      exact card_le_card fun y hy => ((mem_sel.mp hy).2.resolve_right (fun h => u h.1)).2
    rw [if_neg hx,zero_add]
    split
    · exact card_le_card fun y hy => ((mem_sel.mp hy).2.resolve_left (fun h => hx h.1)).2
    next ne =>
      apply Nat.le_of_eq
      apply card_eq_zero.mpr
      exact eq_empty_iff_forall_not_mem.mpr fun _ h =>
        (mem_sel.mp h).2.elim (fun u => hx u.1) (fun u => ne u.1)
  apply le_trans (sum_le_sum step)
  rw [sum_add_distrib,sum_ite_mem,sum_ite_mem,inter_eq_right.mpr sx,inter_eq_right.mpr sy]
  simp only [sum_const,smul_eq_mul]
  linarith

theorem family (v m : ℕ) (large : m+1 ≤ v) :
    let n := v^4
    let b := v^3
    n^3 ≤ b^4 ∧ n*n ≤ b^3 ∧
    ∃ X Y : Finset (Fin n), Disjoint X Y ∧
      Caps (tint X Y) univ (Y.image Sum.inr) b n ∧
      2*m*b^2 ≤ mass (tint X Y) univ (Y.image Sum.inr) ∧
      volume univ (cut X Y) ≤ 2*m*b^2 ∧
      (∀ x y, ¬ (Rich (tint X Y) 4 x y ∧ ¬ cut X Y x y)) ∧
      ∀ x y z, Rich (tint X Y) 4 x y → Rich (tint X Y) 4 y z →
        ¬ Rich (tint X Y) 4 z x := by
  let n := v^4
  let b := v^3
  have hv : 1 ≤ v := by omega
  have room : b + m*b ≤ n := by
    calc
      _ = (m+1)*b := by ring
      _ ≤ v*b := Nat.mul_le_mul_right _ large
      _ = n := by unfold b n; ring
  obtain ⟨X,_,ex⟩ := exists_subset_card_eq
    (s := (univ : Finset (Fin n))) (n := b) (by simp; omega)
  obtain ⟨Y,sub,ey⟩ := exists_subset_card_eq (s := Xᶜ) (n := m*b)
    (by rw [card_compl,Fintype.card_fin,ex]; omega)
  have dis : Disjoint X Y := disjoint_left.mpr fun _ hx hy => mem_compl.mp (sub hy) hx
  have sq : n ≤ b^2 := by
    unfold n b
    rw [← pow_mul]
    exact pow_le_pow_right₀ hv (by decide)
  have o := obstruction (subset_univ X) (subset_univ Y) dis
    (by rw [ex]; exact Nat.one_le_pow 3 v hv)
    (by rw [ex,card_univ,Fintype.card_fin]; exact sq)
  rw [ex,ey,card_univ,Fintype.card_fin,show 2*b*(m*b) = 2*m*b^2 by ring] at o
  refine ⟨by ring_nf; exact le_rfl,?_,X,Y,dis,o.1,o.2.1,o.2.2.1,o.2.2.2,fun _ _ _ i j k =>
    no_triangle dis i j k⟩
  change v^4*v^4 ≤ (v^3)^3
  rw [← pow_add,← pow_mul]
  exact pow_le_pow_right₀ hv (by decide)

end Rainbow.Routes.Barrier
