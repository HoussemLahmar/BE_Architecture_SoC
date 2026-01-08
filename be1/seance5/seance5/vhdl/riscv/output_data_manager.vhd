library ieee;
use ieee.std_logic_1164.all;
library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity output_data_manager is
   port(
      inst     : in  std_logic_vector(32-1 downto 0);
      data_in  : in  std_logic_vector(32-1 downto 0);
      data_out : out std_logic_vector(32-1 downto 0)
   );
end entity;

architecture a of output_data_manager is
   signal funct3   : std_logic_vector(3-1 downto 0);
begin
   funct3 <= inst(14 downto 12);
   
   process(funct3,data_in)
   begin
      case funct3 is
         when F3_SW =>
              -- Word store: pass through all 32 bits
              data_out <= data_in;
         
         when F3_SH =>
              -- Half-word store: replicate lower 16 bits to all positions
              -- This allows the BE generator to select the correct bytes
              data_out <= data_in(15 downto 0) & data_in(15 downto 0);
         
         when F3_SB =>
              -- Byte store: replicate lower 8 bits to all byte positions
              -- This allows the BE generator to select the correct byte
              data_out <= data_in(7 downto 0) & data_in(7 downto 0) & 
                         data_in(7 downto 0) & data_in(7 downto 0);
         
         when others =>
              -- Default case (for load operations or invalid funct3)
              data_out <= data_in;
      end case;
   end process;
end a;