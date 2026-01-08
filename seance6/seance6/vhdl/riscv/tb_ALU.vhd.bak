library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;
use RISCV.pack_RISCV32I_components.all;

library RISCV_reference;

entity tb_ALU is
end entity;

architecture a of tb_ALU is

   for DUT           : ALU use entity riscv.ALU(a);
   for DUT_reference : ALU use entity riscv_reference.ALU(a);

   signal op : toperation;
   signal a  : std_logic_vector(32-1 downto 0);
   signal b  : std_logic_vector(32-1 downto 0);
   signal c  : std_logic_vector(32-1 downto 0);

   signal c_reference : std_logic_vector(32-1 downto 0);
   signal c_ok        : boolean;

begin

   DUT : ALU
	port map(
      op => op,
      a  => a,
      b  => b,
      c  => c 
	);

   process
   begin
      op <= OP_ADD  ; a <= std_logic_vector(to_signed  (-2,32)); b <= std_logic_vector(to_signed  ( 5,32)); wait for 100 ns;
      -- Complétez avec votre code à partir d'ici.
      -- ...
   end process;

   DUT_reference : ALU
	port map(
      op => op,
      a  => a,
      b  => b,
      c  => c_reference 
	);

   --Assertions de validation
   c_ok <= true when c=c_reference else false;

end a;
