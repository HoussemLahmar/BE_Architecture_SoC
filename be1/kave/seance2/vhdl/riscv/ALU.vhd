library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity ALU is
	port(
      op    : in  toperation;
      a     : in  std_logic_vector(32-1 downto 0);
      b     : in  std_logic_vector(32-1 downto 0);
      c     : out std_logic_vector(32-1 downto 0)
	);
end entity;

architecture a of ALU is


begin

	process(op, a, b)
      variable c_tmp : std_logic_vector(32-1 downto 0);
   begin
		case op is
			when OP_ADD   => c_tmp := std_logic_vector(signed(a) + signed(b));
         -- Complétez avec votre code à partir d'ici.
         -- ...
		end case;
      c <= c_tmp;
	end process;
   
end a;