import Mathlib

open Module

/- The rank and presentation definitions follow the TrureTuring formalization
   of arXiv:2603.13550v1, Conjecture 4.8. -/

/-- A partial q-transversal satisfies the avoidance condition for every basis. -/
def FulcherDirectSum.IsPartialQTransversal {F : Type} [Field F] {m k : ℕ}
    (X : Fin k → Submodule F (Fin m → F)) (T : Submodule F (Fin m → F)) : Prop :=
  ∀ s : Finset (Fin m → F), LinearIndependent F (fun b : s => (b : Fin m → F)) →
    Submodule.span F (s : Set (Fin m → F)) = T →
      ∃ f : s → Fin k, Function.Injective f ∧ ∀ b : s, (b : Fin m → F) ∉ X (f b)

/-- The largest dimension of a partial q-transversal inside U. -/
noncomputable def FulcherDirectSum.qTransversalRank {F : Type} [Field F] {m k : ℕ}
    (X : Fin k → Submodule F (Fin m → F)) (U : Submodule F (Fin m → F)) : ℕ :=
  sSup {d | ∃ T : Submodule F (Fin m → F),
    T ≤ U ∧ FulcherDirectSum.IsPartialQTransversal X T ∧ finrank F T = d}

/-- Identify the ambient coordinates with the two summands. -/
def FulcherDirectSum.splitCoordinates {F : Type} [Field F] {m n : ℕ} :
    (Fin (m + n) → F) ≃ₗ[F] (Fin m → F) × (Fin n → F) :=
  (LinearEquiv.piCongrLeft' F (fun _ : Fin (m + n) => F) finSumFinEquiv.symm).trans
    (LinearEquiv.sumArrowLequivProdArrow (Fin m) (Fin n) F F)

def FulcherDirectSum.firstProjection {F : Type} [Field F] {m n : ℕ} :
    (Fin (m + n) → F) →ₗ[F] (Fin m → F) :=
  (LinearMap.fst F _ _).comp FulcherDirectSum.splitCoordinates.toLinearMap

def FulcherDirectSum.secondProjection {F : Type} [Field F] {m n : ℕ} :
    (Fin (m + n) → F) →ₗ[F] (Fin n → F) :=
  (LinearMap.snd F _ _).comp FulcherDirectSum.splitCoordinates.toLinearMap

/-- Pull back each indexed member along its coordinate projection and concatenate. -/
def FulcherDirectSum.concatenatedPresentation {F : Type} [Field F] {m n k ℓ : ℕ}
    (X : Fin k → Submodule F (Fin m → F)) (Y : Fin ℓ → Submodule F (Fin n → F)) :
    Fin (k + ℓ) → Submodule F (Fin (m + n) → F) :=
  Fin.append (fun i => (X i).comap FulcherDirectSum.firstProjection)
    (fun j => (Y j).comap FulcherDirectSum.secondProjection)

open FulcherDirectSum in
/-- Fulcher, arXiv:2603.13550v1, Conjecture 4.8 in the rank formulation of Definition 2.7. -/
def wishpool_target_prop : Prop :=
  ∀ (F : Type) [Field F] [Fintype F] (m n k ℓ : ℕ)
    (X : Fin k → Submodule F (Fin m → F)) (Y : Fin ℓ → Submodule F (Fin n → F))
    (U : Submodule F (Fin (m + n) → F)),
    qTransversalRank (concatenatedPresentation X Y) U =
      sInf {d | ∃ W ≤ U, d = qTransversalRank X (W.map firstProjection) +
        qTransversalRank Y (W.map secondProjection) + (finrank F U - finrank F W)}
