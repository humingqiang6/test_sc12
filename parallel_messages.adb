with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Messages is
   package TIO renames Ada.Text_IO;
   
   -- 定义一个随机数生成器
   subtype Message_Range is Integer range 1..5;
   package Random_Messages is new Ada.Numerics.Discrete_Random(Message_Range);
   Gen : Random_Messages.Generator;
   
   -- 任务类型定义
   task type Message_Task is
      entry Start(Id : in Integer);
   end Message_Task;

   -- 任务实现
   task body Message_Task is
      My_Id : Integer;
      Local_Gen : Random_Messages.Generator;
      Delay_Time : Integer;
   begin
      accept Start(Id : in Integer) do
         My_Id := Id;
      end Start;
      
      -- 初始化本地随机生成器
      Random_Messages.Reset(Local_Gen);
      
      -- 随机延迟，以实现不同的执行顺序
      Delay_Time := Random_Messages.Random(Local_Gen);
      delay Duration(Delay_Time) * 0.2; -- 延迟0.2秒的倍数
      
      TIO.Put_Line("Task " & Integer'Image(My_Id) & " is printing a message in parallel!");
      
      -- 再次随机延迟后打印第二条消息
      Delay_Time := Random_Messages.Random(Local_Gen);
      delay Duration(Delay_Time) * 0.1; -- 延迟0.1秒的倍数
      
      TIO.Put_Line("Task " & Integer'Image(My_Id) & " finished execution.");
   end Message_Task;
   
   -- 声明任务实例
   Task1 : Message_Task;
   Task2 : Message_Task;
   Task3 : Message_Task;
   Task4 : Message_Task;
   Task5 : Message_Task;

begin
   TIO.Put_Line("Starting parallel tasks...");
   
   -- 启动所有任务
   Task1.Start(1);
   Task2.Start(2);
   Task3.Start(3);
   Task4.Start(4);
   Task5.Start(5);
   
   TIO.Put_Line("All tasks have been started and are running in parallel.");
   
   -- 等待一段时间以确保所有任务完成
   delay 2.0;
   
   TIO.Put_Line("Main procedure completed.");
end Parallel_Messages;