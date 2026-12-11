
# EvUL — Type System

## Semantic types

| Type | Meaning |
|---|---|
| Money | Monetary quantity |
| Rate | Dimensionless ratio |
| Weight | Portfolio allocation |
| Return | Investment return |

## Supported operations

### Addition and subtraction
Only identical semantic types can be added or subtracted.

### Multiplication
- Money × Rate → Money
- Weight × Return → Return

### Division
- Money / Money → Rate
- Rate / Rate → Rate
- Weight / Weight → Rate
- Return / Return → Rate

Unsupported combinations are rejected.

## Limitations

This is a deliberately restricted type system.
It is not a complete physical-dimensions or
financial-units calculus.
