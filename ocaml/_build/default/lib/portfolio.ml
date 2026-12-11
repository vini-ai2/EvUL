
let calculate_two_asset ~w1 ~w2 ~r1 ~r2 =
  if Q.compare w1 Q.zero < 0 || Q.compare w2 Q.zero < 0 then
    Error "Portfolio weights cannot be negative"

  else if not (Q.equal (Q.add w1 w2) Q.one) then
    Error "Portfolio weights must sum to 1"

  else
    let expression =
      Ast.Add (
        Ast.Mul (
          Ast.Literal (Quantity.Weight, w1),
          Ast.Literal (Quantity.Return, r1)
        ),
        Ast.Mul (
          Ast.Literal (Quantity.Weight, w2),
          Ast.Literal (Quantity.Return, r2)
        )
      )
    in

    Evaluator.eval expression
