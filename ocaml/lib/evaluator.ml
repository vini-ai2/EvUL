
open Ast

let rec eval_unchecked expr =
  match expr with
  | Literal (_, value) ->
      Ok value

  | Add (a, b) ->
      (match eval_unchecked a, eval_unchecked b with
       | Ok x, Ok y -> Ok (Q.add x y)
       | Error e, _ | _, Error e -> Error e)

  | Sub (a, b) ->
      (match eval_unchecked a, eval_unchecked b with
       | Ok x, Ok y -> Ok (Q.sub x y)
       | Error e, _ | _, Error e -> Error e)

  | Mul (a, b) ->
      (match eval_unchecked a, eval_unchecked b with
       | Ok x, Ok y -> Ok (Q.mul x y)
       | Error e, _ | _, Error e -> Error e)

  | Div (a, b) ->
      (match eval_unchecked a, eval_unchecked b with
       | Ok _, Ok y when Q.equal y Q.zero ->
           Error "Division by zero"
       | Ok x, Ok y -> Ok (Q.div x y)
       | Error e, _ | _, Error e -> Error e)

let eval expr =
  match Typecheck.infer expr with
  | Error e -> Error ("Type error: " ^ e)
  | Ok _ -> eval_unchecked expr
