(* OCaml模块封装数学函数 *)
module MathFunctions = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then 
      failwith "Division by zero"
    else 
      x /. y

  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then 
      failwith "Square root of negative number"
    else 
      sqrt x

  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x

  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y

  (* 三角函数 *)
  let sin x = sin x
  let cos x = cos x
  let tan x = tan x

  (* 对数函数 *)
  let log x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log x
  let log10 x = 
    if x <= 0.0 then 
      failwith "Logarithm of non-positive number"
    else 
      log10 x

  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then 
      failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n

  (* 欧几里得距离 *)
  let euclidean_distance (x1, y1) (x2, y2) = 
    sqrt ((x2 -. x1) ** 2.0 +. (y2 -. y1) ** 2.0)

  (* 圆的面积 *)
  let circle_area radius = 
    if radius < 0.0 then 
      failwith "Radius cannot be negative"
    else 
      3.141592653589793238 *. radius *. radius

  (* 圆的周长 *)
  let circle_circumference radius = 
    if radius < 0.0 then 
      failwith "Radius cannot be negative"
    else 
      2.0 *. 3.141592653589793238 *. radius
end

(* 示例用法 *)
let () =
  Printf.printf "MathFunctions module created successfully!\n";
  let result = MathFunctions.add 5.0 3.0 in
  Printf.printf "5 + 3 = %f\n" result;
  let result = MathFunctions.multiply 4.0 6.0 in
  Printf.printf "4 * 6 = %f\n" result;
  let result = MathFunctions.factorial 5 in
  Printf.printf "5! = %d\n" result