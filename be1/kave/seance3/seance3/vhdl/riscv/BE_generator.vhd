library ieee;
use ieee.std_logic_1164.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity BE_generator is
   port(
      inst    : in  std_logic_vector(32-1 downto 0);
      address : in  std_logic_vector( 2-1 downto 0);
      BE      : out std_logic_vector( 4-1 downto 0)
   );
end entity;

architecture a of BE_generator is

   signal opcode   : std_logic_vector(7-1 downto 0);
   signal funct3   : std_logic_vector(3-1 downto 0);

begin

   opcode <= inst( 6 downto  0);
   funct3 <= inst(14 downto 12);

   process(opcode,funct3,address)
   begin
      case opcode is
      
         when OPCODE_LOAD =>
              case funct3 is
                 when F3_LW  =>
                      BE <= "1111";
                 -- Compléter ici ....
                 when others => BE <= "0000";
              end case;
              
         when OPCODE_STORE =>
              case funct3 is
                 when F3_SW =>
                      BE <= "1111";
                 -- Compléter ici ....
              end case;
         when others => BE <= "0000";
      end case;
   end process;

end a;