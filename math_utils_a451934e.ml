(* OCaml数学函数模块 *)
module Math = struct
  (* 基本算术运算 *)
  let add x y = x +. y
  let subtract x y = x -. y
  let multiply x y = x *. y
  let divide x y = 
    if y = 0.0 then failwith "Division by zero"
    else x /. y
  
  (* 幂运算 *)
  let power base exponent = base ** exponent
  
  (* 平方根 *)
  let sqrt x = 
    if x < 0.0 then failwith "Square root of negative number"
    else Stdlib.sqrt x
  
  (* 绝对值 *)
  let abs x = if x >= 0.0 then x else -. x
  
  (* 最大值和最小值 *)
  let max x y = if x >= y then x else y
  let min x y = if x <= y then x else y
  
  (* 三角函数 *)
  let sin x = Stdlib.sin x
  let cos x = Stdlib.cos x
  let tan x = Stdlib.tan x
  let asin x = Stdlib.asin x
  let acos x = Stdlib.acos x
  let atan x = Stdlib.atan x
  let atan2 y x = Stdlib.atan2 y x
  
  (* 指数和对数函数 *)
  let exp x = Stdlib.exp x
  let log x = Stdlib.log x  (* 自然对数 *)
  let log10 x = Stdlib.log10 x  (* 以10为底的对数 *)
  
  (* 向上和向下取整 *)
  let floor x = Stdlib.floor x
  let ceil x = Stdlib.ceil x
  
  (* 圆周率 *)
  let pi = Stdlib.pi
  
  (* 将度数转换为弧度 *)
  let deg_to_rad deg = deg *. pi /. 180.0
  
  (* 将弧度转换为度数 *)
  let rad_to_deg rad = rad *. 180.0 /. pi
  
  (* 阶乘函数 *)
  let factorial n =
    if n < 0 then failwith "Factorial of negative number"
    else
      let rec fact acc i =
        if i <= 1 then acc
        else fact (acc * i) (i - 1)
      in
      fact 1 n
  
  (* 模幂运算 *)
  let pow_mod base exponent modulus =
    let rec pow_mod_aux acc base exp =
      if exp = 0 then acc
      else if exp mod 2 = 0 then
        pow_mod_aux acc (base * base mod modulus) (exp / 2)
      else
        pow_mod_aux ((acc * base) mod modulus) base (exp - 1)
    in
    pow_mod_aux 1 (base mod modulus) exponent
end