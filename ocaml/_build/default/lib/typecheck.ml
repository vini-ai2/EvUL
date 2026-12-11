
open Quantity
open Ast

let multiply_types a b =
  match (a, b) with
  | Money, Rate | Rate, Money -> Some Money
  | Weight, Return | Return, Weight -> Some Return
  | _ -> None

let divide_types a b =
  match (a, b) with
  | Money, Money
  | Rate, Rate
  | Weight, Weight
  | Return, Return -> Some Rate
  | _ -> None

let rec infer expr =
  match expr with
  | Literal (quantity, _) ->
      Ok quantity

  | Add (a, b) | Sub (a, b) ->
      (match infer a, infer b with
       | Ok t1, Ok t2 when t1 = t2 -> Ok t1
       | Ok t1, Ok t2 ->
           Error ("Cannot add/subtract " ^
                  Quantity.to_string t1 ^ " and " ^
                  Quantity.to_string t2)
       | Error e, _ | _, Error e -> Error e)

  | Mul (a, b) ->
      (match infer a, infer b with
       | Ok t1, Ok t2 ->
           (match multiply_types t1 t2 with
            | Some result -> Ok result
            | None ->
                Error ("Invalid multiplication: " ^
                       Quantity.to_string t1 ^ " * " ^
                       Quantity.to_string t2))
       | Error e, _ | _, Error e -> Error e)

  | Div (a, b) ->
      (match infer a, infer b with
       | Ok t1, Ok t2 ->
           (match divide_types t1 t2 with
            | Some result -> Ok result
            | None ->
                Error ("Invalid division: " ^
                       Quantity.to_string t1 ^ " / " ^
                       Quantity.to_string t2))
       | Error e, _ | _, Error e -> Error e)
