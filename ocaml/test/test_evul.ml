
open Evul

let q n d =
  Q.make (Z.of_int n) (Z.of_int d)

let check name condition =
  if condition then
    Printf.printf "[PASS] %s\n" name
  else (
    Printf.printf "[FAIL] %s\n" name;
    failwith name
  )

let () =
  (* Quantity types *)
  check "Money type"
    (Quantity.to_string Quantity.Money = "Money");

  (* Type inference *)
  let valid =
    Ast.Add (
      Ast.Literal (Quantity.Return, q 1 10),
      Ast.Literal (Quantity.Return, q 1 20)
    )
  in

  check "Same-type addition accepted"
    (Typecheck.infer valid = Ok Quantity.Return);

  let invalid =
    Ast.Add (
      Ast.Literal (Quantity.Money, q 1000 1),
      Ast.Literal (Quantity.Rate, q 1 20)
    )
  in

  check "Money + Rate rejected"
    (match Typecheck.infer invalid with
     | Error _ -> true
     | Ok _ -> false);

  (* Exact evaluation *)
  let arithmetic =
    Ast.Add (
      Ast.Literal (Quantity.Return, q 1 10),
      Ast.Literal (Quantity.Return, q 1 20)
    )
  in

  check "Exact rational addition"
    (match Evaluator.eval arithmetic with
     | Ok result -> Q.equal result (q 3 20)
     | Error _ -> false);

  (* Division by zero *)
let division =
  Ast.Div (
    Ast.Literal (Quantity.Return, q 1 2),
    Ast.Literal (Quantity.Return, q 0 1)
  )
in

check "Division by zero rejected"
  (Evaluator.eval division = Error "Division by zero");

  (* Portfolio calculation *)
  check "Portfolio return equals 7%"
    (match Portfolio.calculate_two_asset
       ~w1:(q 2 5) ~w2:(q 3 5)
       ~r1:(q 1 10) ~r2:(q 1 20) with
     | Ok result -> Q.equal result (q 7 100)
     | Error _ -> false);

  check "Invalid portfolio weights rejected"
    (match Portfolio.calculate_two_asset
       ~w1:(q 1 2) ~w2:(q 1 4)
       ~r1:(q 1 10) ~r2:(q 1 20) with
     | Error _ -> true
     | Ok _ -> false);

  print_endline "\nAll EvUL tests completed."
