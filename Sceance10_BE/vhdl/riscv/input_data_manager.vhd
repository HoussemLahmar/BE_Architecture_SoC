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

   signal funct3 : std_logic_vector(2 downto 0);

begin

   funct3 <= inst(14 downto 12);

   process(funct3, BE, data_in)
   begin
      case funct3 is

         -- SB : Store Byte
when "000" =>
   case BE is
      when "0001" =>  -- octet 0
         data_out(7 downto 0)   <= data_in(7 downto 0);
         data_out(31 downto 8)  <= (others => '0');

      when "0010" =>  -- octet 1
         data_out(15 downto 8)  <= data_in(7 downto 0);
         data_out(31 downto 16) <= (others => '0');
         data_out(7 downto 0)   <= (others => '0');

      when "0100" =>  -- octet 2
         data_out(23 downto 16) <= data_in(7 downto 0);
         data_out(31 downto 24) <= (others => '0');
         data_out(15 downto 0)  <= (others => '0');

      when "1000" =>  -- octet 3
         data_out(31 downto 24) <= data_in(7 downto 0);
         data_out(23 downto 0)  <= (others => '0');

      when others =>
         data_out <= (others => '0');
   end case;

-- SH : Store Halfword
when "001" =>
   case BE is
      when "0011" =>  -- halfword bas
         data_out(15 downto 0)  <= data_in(15 downto 0);
         data_out(31 downto 16) <= (others => '0');

      when "1100" =>  -- halfword haut
         data_out(31 downto 16) <= data_in(15 downto 0);
         data_out(15 downto 0)  <= (others => '0');

      when others =>
         data_out <= (others => '0');
   end case;

-- SW : Store Word
when "010" =>
   data_out <= data_in;

-- Default
when others =>
   data_out <= (others => '0');

      end case;
   end process;

end a;