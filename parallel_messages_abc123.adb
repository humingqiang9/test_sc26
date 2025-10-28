with Ada.Text_IO; use Ada.Text_IO;
with Ada.Numerics.Float_Random;

procedure parallel_messages_abc123 is
   package Random_Generator is new Ada.Numerics.Float_Random;
   use Random_Generator;

   task Task1;
   task Task2;
   task Task3;

   task body Task1 is
      Gen : Generator;
      delay_time : Float;
   begin
      Reset(Gen);
      delay_time := Random(Gen) * 3.0; -- Random delay up to 3 seconds
      delay Duration(delay_time);
      Put_Line("Task 1 is printing a message!");
   end Task1;

   task body Task2 is
      Gen : Generator;
      delay_time : Float;
   begin
      Reset(Gen);
      delay_time := Random(Gen) * 3.0; -- Random delay up to 3 seconds
      delay Duration(delay_time);
      Put_Line("Task 2 is printing a message!");
   end Task2;

   task body Task3 is
      Gen : Generator;
      delay_time : Float;
   begin
      Reset(Gen);
      delay_time := Random(Gen) * 3.0; -- Random delay up to 3 seconds
      delay Duration(delay_time);
      Put_Line("Task 3 is printing a message!");
   end Task3;

begin
   Put_Line("Starting parallel tasks...");
   -- Tasks will execute concurrently
   delay 5.0; -- Wait for all tasks to complete
   Put_Line("All tasks completed.");
end parallel_messages_abc123;