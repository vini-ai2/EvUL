
# EvUL — Architecture

## 1. Overview

EvUL is a typed quantitative expression engine with a
separate Lean 4 mathematical formalisation.

## 2. OCaml execution pipeline

Financial quantity literals
        |
        v
Abstract Syntax Tree
        |
        v
Static Type Inference
        |
        v
Expression Evaluation
        |
        v
Portfolio Calculation

## 3. Components

### Quantity
Defines Money, Rate, Weight and Return.

### AST
Represents arithmetic expressions recursively.

### Typecheck
Infers expression types and rejects unsupported
combinations of financial quantities.

### Evaluator
Evaluates expressions using Zarith rational arithmetic.

### Portfolio
Validates two-asset portfolio weights and calculates
the weighted portfolio return.

## 4. Formal verification

The Lean component formalises the mathematical
bounds of a two-asset convex portfolio.

Given non-negative weights summing to one and
asset returns in [L, U], the portfolio return
must also lie in [L, U].

## 5. Verification boundary

The Lean theorem proves a mathematical property
under its stated assumptions. It does not establish
formal correspondence with the OCaml implementation.
