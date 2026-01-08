library ieee;
use ieee.std_logic_1164.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;

entity BE_generator is
   port(
      inst    : in  std_logic_vector(32-1 downto 0);
      address : in  std_logic_vector(2-1 downto 0); -- least-significant 2 bits of effective address
      BE      : out std_logic_vector(4-1 downto 0)
   );
end entity;

architecture a of BE_generator is

   signal opcode : std_logic_vector(6 downto 0);
   signal funct3 : std_logic_vector(2 downto 0);

begin

   opcode <= inst(6 downto 0);
   funct3 <= inst(14 downto 12);

   process(opcode, funct3, address)
   begin
      BE <= "0000"; -- default

      case opcode is

         -- ---------------- LOAD ----------------
         when OPCODE_LOAD =>
              case funct3 is
                 when F3_LB  => -- Load byte (sign-extended)
                      case address is
                          when "00" => BE <= "0001";
                          when "01" => BE <= "0010";
                          when "10" => BE <= "0100";
                          when "11" => BE <= "1000";
                          when others => BE <= "0000";
                      end case;

                 when F3_LH  => -- Load halfword (16-bit)
                      case address(1) is
                          when '0' => BE <= "0011"; -- lower half
                          when '1' => BE <= "1100"; -- upper half
                          when others => BE <= "0000";
                      end case;

                 when F3_LW  => -- Load word (32-bit)
                      BE <= "1111";

                 when F3_LBU => -- Load byte unsigned
                      case address is
                          when "00" => BE <= "0001";
                          when "01" => BE <= "0010";
                          when "10" => BE <= "0100";
                          when "11" => BE <= "1000";
                          when others => BE <= "0000";
                      end case;

                 when F3_LHU => -- Load halfword unsigned
                      case address(1) is
                          when '0' => BE <= "0011";
                          when '1' => BE <= "1100";
                          when others => BE <= "0000";
                      end case;

                 when others =>
                      BE <= "0000";
              end case;

         -- ---------------- STORE ----------------
         when OPCODE_STORE =>
              case funct3 is
                 when F3_SB => -- Store byte
                      case address is
                          when "00" => BE <= "0001";
                          when "01" => BE <= "0010";
                          when "10" => BE <= "0100";
                          when "11" => BE <= "1000";
                          when others => BE <= "0000";
                      end case;

                 when F3_SH => -- Store halfword
                      case address(1) is
                          when '0' => BE <= "0011";
                          when '1' => BE <= "1100";
                          when others => BE <= "0000";
                      end case;

                 when F3_SW => -- Store word
                      BE <= "1111";

                 when others =>
                      BE <= "0000";
              end case;

         when others =>
              BE <= "0000";

      end case;
   end process;

end architecture;
