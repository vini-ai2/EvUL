# EvUL

A typed quantitative-finance expression engine built with OCaml, exact
rational arithmetic and Lean 4 formalisation.

## Objectives

- Model financial quantities with semantic types.
- Construct mathematical expressions using an abstract syntax tree.
- Reject dimensionally invalid operations through static type checking.
- Evaluate valid expressions using exact rational arithmetic.
- Calculate portfolio returns.
- Formalise mathematical guarantees about portfolio returns in Lean 4.

## Project structure

- `ocaml/` — expression engine and tests.
- `lean/` — formal mathematical definitions and proofs.
- `docs/` — architecture, decisions, verification and development history.

## Verification status

This project is under development. No formal verification claims are made
until the relevant Lean proofs have been compiled and checked.
