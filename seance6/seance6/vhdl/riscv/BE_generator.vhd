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
                      BE <= "1111";  -- Word load: all 4 bytes enabled
                 
                 when F3_LH | F3_LHU =>
                      -- Half-word load: 2 consecutive bytes
                      case address is
                         when "00" => BE <= "0011";  -- H0: bytes 0,1
                         when "10" => BE <= "1100";  -- H1: bytes 2,3
                         when others => BE <= "0000";
                      end case;
                 
                 when F3_LB | F3_LBU =>
                      -- Byte load: 1 byte
                      case address is
                         when "00" => BE <= "0001";  -- B0: byte 0
                         when "01" => BE <= "0010";  -- B1: byte 1
                         when "10" => BE <= "0100";  -- B2: byte 2
                         when "11" => BE <= "1000";  -- B3: byte 3
                         when others => BE <= "0000";
                      end case;
                 
                 when others => BE <= "0000";
              end case;
              
         when OPCODE_STORE =>
              case funct3 is
                 when F3_SW =>
                      BE <= "1111";  -- Word store: all 4 bytes enabled
                 
                 when F3_SH =>
                      -- Half-word store: 2 consecutive bytes
                      case address is
                         when "00" => BE <= "0011";  -- H0: bytes 0,1
                         when "10" => BE <= "1100";  -- H1: bytes 2,3
                         when others => BE <= "0000";
                      end case;
                 
                 when F3_SB =>
                      -- Byte store: 1 byte
                      case address is
                         when "00" => BE <= "0001";  -- B0: byte 0
                         when "01" => BE <= "0010";  -- B1: byte 1
                         when "10" => BE <= "0100";  -- B2: byte 2
                         when "11" => BE <= "1000";  -- B3: byte 3
                         when others => BE <= "0000";
                      end case;
                 
                 when others => BE <= "0000";
              end case;
              
         when others => BE <= "0000";
      end case;
   end process;
end a;