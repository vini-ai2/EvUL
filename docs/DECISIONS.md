# Design Decisions

## D001 — OCaml for the expression engine
OCaml is the implementation language for the typed expression engine.

## D002 — Semantic financial types
Money, Rate, Weight and Return are distinct types to prevent invalid
combinations of financial quantities.

## D003 — Exact rational arithmetic
Zarith is selected to support arbitrary-precision rational calculations.

## D004 — Lean for mathematical formalisation
Lean 4 is used to state and prove portfolio-return properties independently
of the OCaml implementation.
