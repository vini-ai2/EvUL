
type expr =
  | Literal of Quantity.t * Q.t
  | Add of expr * expr
  | Sub of expr * expr
  | Mul of expr * expr
  | Div of expr *expr

let rec to_string expr =
  match expr with
  | Literal (quantity, value) ->
      Quantity.to_string quantity ^ "(" ^ Q.to_string value ^ ")"
  | Add (a, b) ->
      "(" ^ to_string a ^ " + " ^ to_string b ^ ")"
  | Sub (a, b) ->
      "(" ^ to_string a ^ " - " ^ to_string b ^ ")"
  | Mul (a, b) ->
      "(" ^ to_string a ^ " * " ^ to_string b ^ ")"
  | Div (a, b) ->
      "(" ^ to_string a ^ " / " ^ to_string b ^ ")"
