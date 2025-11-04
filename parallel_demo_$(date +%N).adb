with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Demo is
   package TIO renames Ada.Text_IO;
   
   -- 定义一个随机数生成器
   subtype Message_Range is Integer range 1..3;
   package Random_Messages is new Ada.Numerics.Discrete_Random(Message_Range);
   Gen : Random_Messages.Generator;
   
   -- 任务类型定义 - 更简单的版本
   task type Simple_Task is
      entry Start(Id : in Integer; Msg : in String);
   end Simple_Task;

   -- 任务实现
   task body Simple_Task is
      My_Id : Integer;
      My_Msg : String(1..20);
      Msg_Len : Natural;
      Local_Gen : Random_Messages.Generator;
      Delay_Time : Integer;
   begin
      accept Start(Id : in Integer; Msg : in String) do
         My_Id := Id;
         My_Msg(1..Msg'Length) := Msg;
         Msg_Len := Msg'Length;
      end Start;
      
      -- 初始化本地随机生成器
      Random_Messages.Reset(Local_Gen);
      
      -- 随机延迟
      Delay_Time := Random_Messages.Random(Local_Gen);
      delay Duration(Delay_Time) * 0.5;
      
      TIO.Put_Line("Simple Task " & Integer'Image(My_Id) & " says: " & 
                   My_Msg(1..Msg_Len));
      
      -- 再次随机延迟
      Delay_Time := Random_Messages.Random(Local_Gen);
      delay Duration(Delay_Time) * 0.3;
      
      TIO.Put_Line("Simple Task " & Integer'Image(My_Id) & " completed.");
   end Simple_Task;
   
   -- 声明任务实例
   ST1 : Simple_Task;
   ST2 : Simple_Task;
   ST3 : Simple_Task;

begin
   TIO.Put_Line("Starting simple parallel tasks...");
   
   -- 启动所有任务
   ST1.Start(1, "Hello from task 1!");
   ST2.Start(2, "Greetings from task 2!");
   ST3.Start(3, "Message from task 3!");
   
   TIO.Put_Line("All simple tasks have been started.");
   
   -- 等待一段时间以确保所有任务完成
   delay 3.0;
   
   TIO.Put_Line("Simple demo procedure completed.");
end Parallel_Demo;