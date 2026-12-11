
open Evul

let q n d =
  Q.make (Z.of_int n) (Z.of_int d)

let () =
  let result =
    Portfolio.calculate_two_asset
      ~w1:(q 2 5)
      ~w2:(q 3 5)
      ~r1:(q 1 10)
      ~r2:(q 1 20)
  in

  (match result with
   | Ok value ->
       Printf.printf "Portfolio return: %s\n" (Q.to_string value)
   | Error e ->
       Printf.printf "Error: %s\n" e);

  let invalid =
    Portfolio.calculate_two_asset
      ~w1:(q 1 2)
      ~w2:(q 1 4)
      ~r1:(q 1 10)
      ~r2:(q 1 20)
  in

  match invalid with
  | Ok _ -> print_endline "ERROR: Invalid weights accepted"
  | Error e -> Printf.printf "Correctly rejected: %s\n" e
