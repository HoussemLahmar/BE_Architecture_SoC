library ieee;
use ieee.std_logic_1164.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;
use RISCV.pack_RISCV32I_components.all;

entity tb_controller is
end entity;

architecture a of tb_controller is

   signal inst_str : string(1 to 20);

   signal inst          : std_logic_vector(32-1 downto 0);
   signal C             : std_logic_vector(32-1 downto 0);
   
   signal decoded_inst  : tinstruction;
   signal reg_write     : std_logic;
   signal PCrs1d_select : integer range 0 to 1;
   signal imm4BJI_select: integer range 0 to 3;
   signal A_select      : integer range 0 to 1;
   signal B_select      : integer range 0 to 4;
   signal op            : toperation;
   signal data_write    : std_logic;
   signal data_read     : std_logic;
   signal rdd_select    : integer range 0 to 1;

begin

   DUT : controller
   port map(
      inst           => inst,
      C              => C,
      decoded_inst   => decoded_inst,
      reg_write      => reg_write,
      PCrs1d_select  => PCrs1d_select,
      imm4BJI_select => imm4BJI_select,
      A_select       => A_select,
      B_select       => B_select,
      op             => op,
      data_write     => data_write,
      data_read      => data_read,
      rdd_select     => rdd_select
   );

   process
   begin
      -- Test cases with expected control signal patterns
      
      -- LOAD Instructions
      -- lb : load byte (reg_write=1, data_read=1, rdd_select=1, B_select=2 for immI)
      inst_str <= "lb   x5, 0(x3)      "; inst <= x"00018283"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "lb: reg_write should be 1" severity error;
      assert data_read = '1' report "lb: data_read should be 1" severity error;
      assert data_write = '0' report "lb: data_write should be 0" severity error;
      assert rdd_select = 1 report "lb: rdd_select should be 1" severity error;
      assert B_select = 2 report "lb: B_select should be 2 (immI)" severity error;
      
      -- lw : load word
      inst_str <= "lw   x7, 8(x5)      "; inst <= x"0082a383"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "lw: reg_write should be 1" severity error;
      assert data_read = '1' report "lw: data_read should be 1" severity error;
      assert rdd_select = 1 report "lw: rdd_select should be 1" severity error;

      -- STORE Instructions
      -- sw : store word (reg_write=0, data_write=1, B_select=3 for immS)
      inst_str <= "sw   x4, 4(x3)      "; inst <= x"00422223"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '0' report "sw: reg_write should be 0" severity error;
      assert data_write = '1' report "sw: data_write should be 1" severity error;
      assert data_read = '0' report "sw: data_read should be 0" severity error;
      assert B_select = 3 report "sw: B_select should be 3 (immS)" severity error;

      -- OP-IMM Instructions
      -- addi : add immediate (reg_write=1, B_select=2 for immI)
      inst_str <= "addi x5, x3, 10     "; inst <= x"00a18293"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "addi: reg_write should be 1" severity error;
      assert data_write = '0' report "addi: data_write should be 0" severity error;
      assert data_read = '0' report "addi: data_read should be 0" severity error;
      assert rdd_select = 0 report "addi: rdd_select should be 0 (ALU result)" severity error;
      assert B_select = 2 report "addi: B_select should be 2 (immI)" severity error;
      assert A_select = 0 report "addi: A_select should be 0 (rs1d)" severity error;
      
      -- OP Instructions (Register-Register)
      -- add : add (reg_write=1, B_select=0 for rs2d)
      inst_str <= "add  x5, x3, x4     "; inst <= x"004182b3"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "add: reg_write should be 1" severity error;
      assert B_select = 0 report "add: B_select should be 0 (rs2d)" severity error;
      assert A_select = 0 report "add: A_select should be 0 (rs1d)" severity error;
      assert rdd_select = 0 report "add: rdd_select should be 0 (ALU result)" severity error;
      
      -- sub : subtract
      inst_str <= "sub  x6, x5, x4     "; inst <= x"40428333"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "sub: reg_write should be 1" severity error;
      assert B_select = 0 report "sub: B_select should be 0 (rs2d)" severity error;

      -- BRANCH Instructions
      -- beq : branch if equal (condition true - should take branch)
      inst_str <= "beq  x1, x2, label  "; inst <= x"00208263"; C <= x"00000001"; wait for 100 ns;
      assert reg_write = '0' report "beq(taken): reg_write should be 0" severity error;
      assert imm4BJI_select = 1 report "beq(taken): imm4BJI_select should be 1 (immB)" severity error;
      assert data_write = '0' report "beq(taken): data_write should be 0" severity error;
      assert data_read = '0' report "beq(taken): data_read should be 0" severity error;
      
      -- beq : branch if equal (condition false - should not take branch)
      inst_str <= "beq  x1, x2, label  "; inst <= x"00208263"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '0' report "beq(not taken): reg_write should be 0" severity error;
      assert imm4BJI_select = 0 report "beq(not taken): imm4BJI_select should be 0" severity error;
      
      -- bne : branch if not equal (condition true - should take branch)
      inst_str <= "bne  x3, x4, label  "; inst <= x"00421463"; C <= x"00000000"; wait for 100 ns;
      assert imm4BJI_select = 1 report "bne(taken): imm4BJI_select should be 1 (immB)" severity error;
      
      -- bne : branch if not equal (condition false - should not take branch)  
      inst_str <= "bne  x3, x4, label  "; inst <= x"00421463"; C <= x"00000001"; wait for 100 ns;
      assert imm4BJI_select = 0 report "bne(not taken): imm4BJI_select should be 0" severity error;

      -- JUMP Instructions
      -- jal : jump and link (reg_write=1, PCrs1d_select=1, imm4BJI_select=2)
      inst_str <= "jal  x1, label      "; inst <= x"008000ef"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "jal: reg_write should be 1" severity error;
      assert PCrs1d_select = 1 report "jal: PCrs1d_select should be 1 (PC)" severity error;
      assert imm4BJI_select = 2 report "jal: imm4BJI_select should be 2 (immJ)" severity error;
      assert A_select = 1 report "jal: A_select should be 1 (PC)" severity error;
      
      -- jalr : jump and link register (reg_write=1, PCrs1d_select=1, B_select=2)
      inst_str <= "jalr x2, x3, 4      "; inst <= x"00418167"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "jalr: reg_write should be 1" severity error;
      assert PCrs1d_select = 1 report "jalr: PCrs1d_select should be 1 (PC)" severity error;
      assert B_select = 2 report "jalr: B_select should be 2 (immI)" severity error;
      assert A_select = 1 report "jalr: A_select should be 1 (PC)" severity error;

      -- UPPER IMMEDIATE Instructions
      -- lui : load upper immediate (reg_write=1, B_select=4 for immU)
      inst_str <= "lui  x5, 0x12345    "; inst <= x"123452b7"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "lui: reg_write should be 1" severity error;
      assert B_select = 4 report "lui: B_select should be 4 (immU)" severity error;
      assert A_select = 0 report "lui: A_select should be 0" severity error;
      
      -- auipc : add upper immediate to pc (reg_write=1, A_select=1 for PC, B_select=4)
      inst_str <= "auipc x6, 0x1000    "; inst <= x"01000317"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '1' report "auipc: reg_write should be 1" severity error;
      assert A_select = 1 report "auipc: A_select should be 1 (PC)" severity error;
      assert B_select = 4 report "auipc: B_select should be 4 (immU)" severity error;

      -- Invalid instruction
      inst_str <= "invalid instruction "; inst <= x"ffffffff"; C <= x"00000000"; wait for 100 ns;
      assert reg_write = '0' report "invalid: reg_write should be 0" severity error;
      assert data_write = '0' report "invalid: data_write should be 0" severity error;
      assert data_read = '0' report "invalid: data_read should be 0" severity error;

      -- Test completed
      report "All tests completed successfully!" severity note;
      wait;
   end process;

end a;