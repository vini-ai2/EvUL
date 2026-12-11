# EvUL � Development Progress

## Entry 001 � 8 December 2026

### Project identity
- Project name: EvUL.
- Focus: typed quantitative-finance expression engine and formal verification.

### Verified development environment
| Component | Version | Status |
|---|---|---|
| OCaml | 5.4.1 | Verified |
| ocamlc | 5.4.1 | Verified |
| Dune | 3.25.0 | Verified |
| opam | 2.6.1 | Verified |
| Zarith | 1.14 | Installed |
| Lean | 4.36.0 | Verified |
| Lake | 5.0.0-src+611c117 | Verified |

### Initial architecture
- OCaml expression engine.
- Semantic financial quantity types.
- AST-based expression representation.
- Static type checker.
- Exact rational evaluator.
- Portfolio-return calculation.
- Lean formalisation of portfolio-return bounds.

### Initial implementation
Pending repository initialisation and build verification.

### Outstanding
- Verify Mathlib availability.
- Initialise and compile the OCaml project.
- Implement expression AST and type checker.
- Implement rational evaluator.
- Formalise and compile Lean theorem.
- Add tests and document actual results.

### Important verification boundary
A Lean proof about the mathematical portfolio model does not automatically
prove that the OCaml implementation correctly implements that model.


## Entry 004 — Initial AST implementation

- Added recursive expression type.
- Added integer literals and four arithmetic operations.
- Implemented recursive expression pretty-printer.
- Added a nested arithmetic expression demonstration.

Verification: pending.

## Entry 005 — Static type checker

- Implemented recursive AST type inference.
- Added same-type addition and subtraction rules.
- Added Money × Rate → Money.
- Added Weight × Return → Return.
- Invalid combinations return descriptive errors.
- Division remains intentionally unsupported.

Verification: pending execution.

### Debugging — Type checker namespace collision
- Encountered ambiguous `to_string` resolution due to opening Ast and Quantity.
- Resolved by explicitly qualifying Quantity.to_string.
- Reinforces explicit module qualification in OCaml.

## Entry 006 — Exact rational evaluator

- Implemented recursive expression evaluation.
- Added exact addition, subtraction, multiplication and division.
- Evaluator invokes static type inference before execution.
- Added division-by-zero protection.
- Portfolio example expected to evaluate to 7/100.

Verification: pending execution.
## Entry 007 — Two-asset portfolio module

- Added dedicated Portfolio module.
- Implemented two-asset weighted-return calculation.
- Added non-negative weight validation.
- Added exact weight-sum validation.
- Reuses AST, type checker and evaluator.
- Verification: pending execution.
## Entry 008 — Automated test suite

- Added tests for financial quantity representation.
- Tested valid and invalid expression typing.
- Tested exact rational arithmetic.
- Tested division-by-zero handling.
- Tested two-asset portfolio calculation.
- Tested invalid portfolio weights.

Verification: pending actual test execution.

## Entry 009 — Lean formal verification

### Objective
Formalise the bounds of a two-asset convex portfolio return.

### Mathematical assumptions
- Both weights are non-negative.
- Weights sum to one.
- Both asset returns lie in [L, U].

### Target
Prove that the weighted portfolio return also lies in [L, U].

### Verification
Pending Lean compilation.


## Entry 010 — Portfolio theorem validation

- Formalised two-asset portfolio return bounds over rational numbers.
- Proved lower and upper bounds using non-negative weights summing to one.
- Added a 40/60 allocation example.
- Added a 100/0 boundary allocation example.
- Lean compilation: verified only after successful lake build.

## Entry 012 — Architecture documentation

- Documented OCaml execution pipeline.
- Documented module responsibilities.
- Documented financial semantic types.
- Documented supported arithmetic rules.
- Clarified the boundary between Lean mathematical
  verification and OCaml implementation correctness.
- Lean audit: pending.


## Entry 013 — Lean formal verification audit

### Build
- `lake build`: PASS (6 jobs).
- PortfolioBounds.lean: PASS.

### Theorem
Proved that a two-asset portfolio return lies
within the interval containing both asset returns,
provided weights are non-negative and sum to one.

### Examples
- 40/60 portfolio allocation.
- 100/0 boundary allocation.

### Axiom audit
Inspected dependencies using `#print axioms`.

Reported dependencies:
- propext
- Classical.choice
- Quot.sound

No sorry placeholders in the authored theorem.

### Verification boundary
The proof establishes a mathematical property of the
formal Lean model, not correctness of the OCaml engine.
### Lean source audit

- Initial recursive search included Mathlib dependencies.
- Matches were found in dependency test and implementation files.
- These are not authored EvUL source files.
- Re-running the search against lean/EvUL only.
- Theorem-specific sorry audit pending.
