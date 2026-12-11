type t =
  | Money
  | Rate
  | Weight
  | Return

let to_string = function
  | Money -> "Money"
  | Rate -> "Rate"
  | Weight -> "Weight"
  | Return -> "Return"
