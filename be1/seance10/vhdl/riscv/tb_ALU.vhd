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
   signal a  : std_logic_vector(31 downto 0);
   signal b  : std_logic_vector(31 downto 0);
   signal c  : std_logic_vector(31 downto 0);

   signal c_reference : std_logic_vector(31 downto 0);
   signal c_ok        : boolean;

begin

   -- DUT under test
   DUT : ALU
      port map(
         op => op,
         a  => a,
         b  => b,
         c  => c
      );

   -- Reference model
   DUT_reference : ALU
      port map(
         op => op,
         a  => a,
         b  => b,
         c  => c_reference
      );

   -- Assertions
   c_ok <= (c = c_reference);

   stim_proc : process
   begin
      -- ADD test
      op <= OP_ADD;  a <= std_logic_vector(to_signed(-2, 32)); b <= std_logic_vector(to_signed(5, 32));
      wait for 100 ns;
      assert c_ok report "ADD failed" severity error;

      -- SUB test
      op <= OP_SUB;  a <= std_logic_vector(to_signed(10, 32)); b <= std_logic_vector(to_signed(4, 32));
      wait for 100 ns;
      assert c_ok report "SUB failed" severity error;

      -- AND test
      op <= OP_AND;  a <= x"FFFF0000"; b <= x"00FF00FF";
      wait for 100 ns;
      assert c_ok report "AND failed" severity error;

      -- OR test
      op <= OP_OR;   a <= x"12345678"; b <= x"00FF00FF";
      wait for 100 ns;
      assert c_ok report "OR failed" severity error;

      -- XOR test
      op <= OP_XOR;  a <= x"AAAAAAAA"; b <= x"55555555";
      wait for 100 ns;
      assert c_ok report "XOR failed" severity error;

      -- Equality test
      op <= OP_EQ;   a <= x"00000005"; b <= x"00000005";
      wait for 100 ns;
      assert c_ok report "EQ failed" severity error;

      -- Inequality test
      op <= OP_NEQ;  a <= x"00000005"; b <= x"00000007";
      wait for 100 ns;
      assert c_ok report "NEQ failed" severity error;

      -- Signed less-than test
      op <= OP_LT;   a <= std_logic_vector(to_signed(-1, 32)); b <= std_logic_vector(to_signed(1, 32));
      wait for 100 ns;
      assert c_ok report "LT failed" severity error;

      -- Unsigned less-than test
      op <= OP_LTU;  a <= x"00000001"; b <= x"FFFFFFFF";
      wait for 100 ns;
      assert c_ok report "LTU failed" severity error;

      -- Signed greater-or-equal test
      op <= OP_GE;   a <= std_logic_vector(to_signed(-1, 32)); b <= std_logic_vector(to_signed(-1, 32));
      wait for 100 ns;
      assert c_ok report "GE failed" severity error;

      -- Unsigned greater-or-equal test
      op <= OP_GEU;  a <= x"FFFFFFFF"; b <= x"00000001";
      wait for 100 ns;
      assert c_ok report "GEU failed" severity error;

      -- Shift left
      op <= OP_SLL;  a <= x"00000001"; b <= x"00000004";
      wait for 100 ns;
      assert c_ok report "SLL failed" severity error;

      -- Shift right logical
      op <= OP_SRL;  a <= x"F0000000"; b <= x"00000004";
      wait for 100 ns;
      assert c_ok report "SRL failed" severity error;

      -- Shift right arithmetic
      op <= OP_SRA;  a <= std_logic_vector(to_signed(-16, 32)); b <= x"00000002";
      wait for 100 ns;
      assert c_ok report "SRA failed" severity error;

      -- Pass A
      op <= OP_PASSA; a <= x"DEADBEEF"; b <= x"12345678";
      wait for 100 ns;
      assert c_ok report "PASSA failed" severity error;

      -- Pass B
      op <= OP_PASSB; a <= x"DEADBEEF"; b <= x"12345678";
      wait for 100 ns;
      assert c_ok report "PASSB failed" severity error;

      report "All ALU tests completed successfully!" severity note;
      wait;
   end process;

end a;

