-- Ada package for mathematical operations
-- File: math_ops_1761577367647034638.adb

package Math_Ops is
   -- Function to add two integers
   function Add(A, B : Integer) return Integer;
   
   -- Function to subtract two integers
   function Subtract(A, B : Integer) return Integer;
   
   -- Function to multiply two integers
   function Multiply(A, B : Integer) return Integer;
   
   -- Function to divide two integers (with division by zero check)
   function Divide(A, B : Integer) return Integer;
   
   -- Function to calculate power of a number
   function Power(Base, Exponent : Integer) return Integer;
   
   -- Function to calculate factorial
   function Factorial(N : Integer) return Integer;
   
end Math_Ops;

package body Math_Ops is
   function Add(A, B : Integer) return Integer is
   begin
      return A + B;
   end Add;
   
   function Subtract(A, B : Integer) return Integer is
   begin
      return A - B;
   end Subtract;
   
   function Multiply(A, B : Integer) return Integer is
   begin
      return A * B;
   end Multiply;
   
   function Divide(A, B : Integer) return Integer is
   begin
      if B = 0 then
         raise Constraint_Error with "Division by zero";
      end if;
      return A / B;
   end Divide;
   
   function Power(Base, Exponent : Integer) return Integer is
      Result : Integer := 1;
      Abs_Exponent : Natural := abs Exponent;
   begin
      for I in 1 .. Abs_Exponent loop
         Result := Result * Base;
      end loop;
      
      if Exponent < 0 then
         return 1 / Result;
      else
         return Result;
      end if;
   end Power;
   
   function Factorial(N : Integer) return Integer is
      Result : Integer := 1;
   begin
      if N < 0 then
         raise Constraint_Error with "Factorial of negative number is not defined";
      end if;
      
      for I in 1 .. N loop
         Result := Result * I;
      end loop;
      
      return Result;
   end Factorial;

end Math_Ops;