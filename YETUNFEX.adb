with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Print is
   task type Printer_Task;
   type Task_Access is access Printer_Task;

   -- 生成随机名称的函数
   subtype Name_Char is Character range 'A' .. 'Z';
   package Random_Names is new Ada.Numerics.Discrete_Random(Name_Char);
   use Random_Names;
   
   Gen: Random_Names.Generator;

   task body Printer_Task is
      Task_Name : String(1..5);
      Rand_Num : Integer;
   begin
      -- 生成随机名称
      Reset(Gen);
      for I in Task_Name'Range loop
         Task_Name(I) := Random(Gen);
      end loop;
      
      Rand_Num := Integer(Random(Gen)) * 10; -- 生成一个随机数用于区分任务
      
      for I in 1..3 loop
         Put_Line("Task " & Task_Name & " printing message " & Integer'Image(I));
         delay 0.1; -- 短暂延迟以展示并行性
      end loop;
   end Printer_Task;

   -- 创建多个任务实例
   Task1 : aliased Printer_Task;
   Task2 : aliased Printer_Task;
   Task3 : aliased Printer_Task;

begin
   Put_Line("Starting parallel tasks...");
   -- 任务会自动开始执行
   delay 1.0; -- 等待所有任务完成
   Put_Line("All tasks completed.");
end Parallel_Print;