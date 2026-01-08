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
end entity BE_generator;

architecture a of BE_generator is
   signal opcode   : std_logic_vector(7-1 downto 0);
   signal funct3   : std_logic_vector(3-1 downto 0);
begin
   opcode <= inst( 6 downto  0);
   funct3 <= inst(14 downto 12);
   
   process(opcode, funct3, address)
   begin
      -- Default assignment to avoid latches
      BE <= "0000";
      
      case opcode is
         when OPCODE_LOAD =>
            case funct3 is
               when F3_LW =>  -- Load Word (32 bits)
                  BE <= "1111";
                  
               when F3_LH | F3_LHU =>  -- Load Half-word (16 bits), signed/unsigned
                  case address is
                     when "00" => BE <= "0011";  -- Half-word at bytes 0-1
                     when "10" => BE <= "1100";  -- Half-word at bytes 2-3
                     when others => BE <= "0000";  -- Invalid alignment
                  end case;
                  
               when F3_LB | F3_LBU =>  -- Load Byte (8 bits), signed/unsigned
                  case address is
                     when "00" => BE <= "0001";  -- Byte 0
                     when "01" => BE <= "0010";  -- Byte 1
                     when "10" => BE <= "0100";  -- Byte 2
                     when "11" => BE <= "1000";  -- Byte 3
                     when others => BE <= "0000";
                  end case;
                  
               when others => 
                  BE <= "0000";
            end case;
              
         when OPCODE_STORE =>
            case funct3 is
               when F3_SW =>  -- Store Word (32 bits)
                  BE <= "1111";
                  
               when F3_SH =>  -- Store Half-word (16 bits)
                  case address is
                     when "00" => BE <= "0011";  -- Half-word at bytes 0-1
                     when "10" => BE <= "1100";  -- Half-word at bytes 2-3
                     when others => BE <= "0000";  -- Invalid alignment
                  end case;
                  
               when F3_SB =>  -- Store Byte (8 bits)
                  case address is
                     when "00" => BE <= "0001";  -- Byte 0
                     when "01" => BE <= "0010";  -- Byte 1
                     when "10" => BE <= "0100";  -- Byte 2
                     when "11" => BE <= "1000";  -- Byte 3
                     when others => BE <= "0000";
                  end case;
                  
               when others => 
                  BE <= "0000";
            end case;
            
         when others => 
            BE <= "0000";
      end case;
   end process;
end architecture a;