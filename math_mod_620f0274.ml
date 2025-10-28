module Math = struct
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
  let log x = log x  (* natural logarithm *)
  let log10 x = log10 x
  let log_base base x = (log x) /. (log base)

  (* Absolute value and sign *)
  let abs x = if x >= 0.0 then x else -. x
  let sign x = 
    if x > 0.0 then 1.0
    else if x < 0.0 then -1.0
    else 0.0

  (* Constants *)
  let pi = 3.14159265358979323846
  let e = 2.71828182845904523536

  (* Ceiling and floor functions *)
  let ceil x = ceil x
  let floor x = floor x

  (* Minimum and maximum *)
  let min x y = if x < y then x else y
  let max x y = if x > y then x else y
end

(* Example usage *)
let () =
  Printf.printf "Example calculations using Math module:\n";
  Printf.printf "2 + 3 = %f\n" (Math.add 2.0 3.0);
  Printf.printf "5 - 2 = %f\n" (Math.subtract 5.0 2.0);
  Printf.printf "4 * 6 = %f\n" (Math.multiply 4.0 6.0);
  Printf.printf "8 / 2 = %f\n" (Math.divide 8.0 2.0);
  Printf.printf "2^3 = %f\n" (Math.power 2.0 3.0);
  Printf.printf "sqrt(16) = %f\n" (Math.sqrt 16.0);
  Printf.printf "sin(pi/2) = %f\n" (Math.sin (Math.pi /. 2.0));
  Printf.printf "log(e) = %f\n" (Math.log Math.e);
  Printf.printf "abs(-5) = %f\n" (Math.abs (-5.0));
  Printf.printf "max(3, 7) = %f\n" (Math.max 3.0 7.0)