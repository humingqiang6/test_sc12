with Ada.Text_IO; use Ada.Text_IO;
with Math_Ops; use Math_Ops;

procedure Test_Math is
   Result : Integer;
begin
   Put_Line("Testing Math_Ops package:");
   
   Result := Add(10, 5);
   Put_Line("10 + 5 = " & Integer'Image(Result));
   
   Result := Subtract(10, 5);
   Put_Line("10 - 5 = " & Integer'Image(Result));
   
   Result := Multiply(10, 5);
   Put_Line("10 * 5 = " & Integer'Image(Result));
   
   Result := Divide(10, 5);
   Put_Line("10 / 5 = " & Integer'Image(Result));
   
   Result := Power(2, 3);
   Put_Line("2 ^ 3 = " & Integer'Image(Result));
end Test_Math;