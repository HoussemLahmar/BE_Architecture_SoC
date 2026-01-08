library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_textio.all;

library std;
use std.textio.all;

entity trace_generator is
   port(
      reset  : in  std_logic;
      clk    : in  std_logic;
      enable : in  std_logic;
      PC     : in  std_logic_vector(32-1 downto 0);
      inst   : in  std_logic_vector
   );
end entity;

architecture a of trace_generator is

   file f : text;

begin

   process(reset,clk)
		variable l : line;
      variable t : time;
      variable file_already_opened : boolean :=  false;
		begin
         if falling_edge(reset)
            then if (file_already_opened = false)
                    then file_already_opened := true;
                         file_open(f, "modelsim.trc", write_mode);
                         write(l,string'("Address     Instr.   Time"));
                         writeline(f, l);
                 end if;
            else if (reset='0' and clk'event and clk='1')
                    then if (enable='1')
                            then write (l,string'("0x"));
                                 hwrite(l,PC,right,8);
                                 write (l,string'(": "));
                                 hwrite(l,inst,right,8);
                                 write (l,string'(" "));
                                 t := now;
                                 write (l,t);
                                 writeline(f, l);
                         end if;
                 end if;
         end if;
   end process;                 

end a;