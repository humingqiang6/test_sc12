(* OCaml module encapsulating mathematical functions *)
module MathFunctions = struct
  (* Basic arithmetic operations *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y

  (* Power and root functions *)
  let power base exponent = base ** exponent
  let square x = x *. x
  let cube x = x *. x *. x
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else sqrt x

  (* Trigonometric functions *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x
  let asin x = asin x
  let acos x = acos x
  let atan x = atan x

  (* Exponential and logarithmic functions *)
  let exp x = exp x
  let ln x = log x
  let log10 x = log10 x

  (* Absolute value *)
  let abs x = if x >= 0.0 then x else -. x

  (* Maximum and minimum *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* Factorial function *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* Greatest Common Divisor *)
  let gcd a b =
    let rec gcd_inner a b =
      if b = 0 then a
      else gcd_inner b (a mod b)
    in
    gcd_inner (abs a) (abs b)

  (* Least Common Multiple *)
  let lcm a b =
    if a = 0 || b = 0 then 0
    else abs (a * b) / (gcd a b)
end

(* Example usage *)
let () =
  print_endline "MathFunctions Module Example:";
  print_endline (string_of_float (MathFunctions.add 5.0 3.0));
  print_endline (string_of_float (MathFunctions.multiply 4.0 6.0));
  print_endline (string_of_float (MathFunctions.sqrt 16.0));
  print_endline (string_of_int (MathFunctions.factorial 5));
  print_endline (string_of_int (MathFunctions.gcd 12 8))