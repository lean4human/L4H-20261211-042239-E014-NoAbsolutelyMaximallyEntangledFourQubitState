import Mathlib

open Matrix
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let cutIndex : Fin 3 → Matrix (Fin 4) (Fin 4) (Fin 16) :=
    fun cut =>
      ![!![0, 1, 2, 3; 4, 5, 6, 7; 8, 9, 10, 11; 12, 13, 14, 15],
        !![0, 1, 4, 5; 2, 3, 6, 7; 8, 9, 12, 13; 10, 11, 14, 15],
        !![0, 2, 4, 6; 1, 3, 5, 7; 8, 10, 12, 14; 9, 11, 13, 15]] cut
  ¬ ∃ z : Fin 16 → ℂ,
    (∑ i, Complex.normSq (z i)) = 1 ∧
    ∀ (cut : Fin 3) (r s : Fin 4),
      ((∑ b : Fin 4, z (cutIndex cut r b) * star (z (cutIndex cut s b))) =
        if r = s then (1 : ℂ) / 4 else 0) ∧
      ((∑ b : Fin 4, z (cutIndex cut b r) * star (z (cutIndex cut b s))) =
        if r = s then (1 : ℂ) / 4 else 0)
