library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity input_data_manager is
	port(
      inst     : in  std_logic_vector(32-1 downto 0);
      BE       : in  std_logic_vector( 4-1 downto 0);
      data_in  : in  std_logic_vector(32-1 downto 0);
      data_out : out std_logic_vector(32-1 downto 0)
	);
end entity;

architecture a of input_data_manager is
   signal funct3   : std_logic_vector(3-1 downto 0);
begin
   funct3 <= inst(14 downto 12);
   
   process(funct3,BE,data_in)
   begin
      case (funct3) is
         when F3_LW =>
              -- Word load: pass through all 32 bits
              data_out <= data_in;
         
         when F3_LH =>
              -- Half-word load (signed): sign extend based on BE
              case BE is
                 when "0011" => 
                    -- H0: lower half-word (bits 15:0), sign extend bit 15
                    data_out <= (31 downto 16 => data_in(15)) & data_in(15 downto 0);
                 when "1100" => 
                    -- H1: upper half-word (bits 31:16), sign extend bit 31
                    data_out <= (31 downto 16 => data_in(31)) & data_in(31 downto 16);
                 when others => 
                    data_out <= (others => '0');
              end case;
         
         when F3_LHU =>
              -- Half-word load (unsigned): zero extend based on BE
              case BE is
                 when "0011" => 
                    -- H0: lower half-word (bits 15:0), zero extend
                    data_out <= x"0000" & data_in(15 downto 0);
                 when "1100" => 
                    -- H1: upper half-word (bits 31:16), zero extend
                    data_out <= x"0000" & data_in(31 downto 16);
                 when others => 
                    data_out <= (others => '0');
              end case;
         
         when F3_LB =>
              -- Byte load (signed): sign extend based on BE
              case BE is
                 when "0001" => 
                    -- B0: byte 0 (bits 7:0), sign extend bit 7
                    data_out <= (31 downto 8 => data_in(7)) & data_in(7 downto 0);
                 when "0010" => 
                    -- B1: byte 1 (bits 15:8), sign extend bit 15
                    data_out <= (31 downto 8 => data_in(15)) & data_in(15 downto 8);
                 when "0100" => 
                    -- B2: byte 2 (bits 23:16), sign extend bit 23
                    data_out <= (31 downto 8 => data_in(23)) & data_in(23 downto 16);
                 when "1000" => 
                    -- B3: byte 3 (bits 31:24), sign extend bit 31
                    data_out <= (31 downto 8 => data_in(31)) & data_in(31 downto 24);
                 when others => 
                    data_out <= (others => '0');
              end case;
         
         when F3_LBU =>
              -- Byte load (unsigned): zero extend based on BE
              case BE is
                 when "0001" => 
                    -- B0: byte 0 (bits 7:0), zero extend
                    data_out <= x"000000" & data_in(7 downto 0);
                 when "0010" => 
                    -- B1: byte 1 (bits 15:8), zero extend
                    data_out <= x"000000" & data_in(15 downto 8);
                 when "0100" => 
                    -- B2: byte 2 (bits 23:16), zero extend
                    data_out <= x"000000" & data_in(23 downto 16);
                 when "1000" => 
                    -- B3: byte 3 (bits 31:24), zero extend
                    data_out <= x"000000" & data_in(31 downto 24);
                 when others => 
                    data_out <= (others => '0');
              end case;
         
         when others =>
              -- Default case: pass through
              data_out <= data_in;
      end case;
   end process;
end a;