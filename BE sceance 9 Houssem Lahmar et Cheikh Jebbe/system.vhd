library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_components.all;

library memory;
use memory.pack_memory_components.all;

library uart;
use uart.pack_uart_components.all;

library soc;
use soc.pack_axi_types.all;
use soc.pack_soc_components.all;

library gpio;
use gpio.pack_gpio_components.all;

library copro;
use copro.pack_copro_components.all;

entity system is
   generic(
      PC_START_ADDRESS    : std_logic_vector(32-1 downto 0) := x"0000_0000";
      SIMULATION          : boolean                         := false;
      TRACE               : boolean                         := true;
      PROGRAM_FILE_NAME   : string                          := "I0.mem";
      CONSTANTS_FILE_NAME : string                          := "D1.mem"
   );
   port(
      reset  : in std_logic;
      clk    : in std_logic;
      enable : in  std_logic
   );
end entity;

architecture a of system is

   --CPU0
   --Instruction channels
   ----Read command
   signal CPU0_inst_ARvalid : std_logic;
   signal CPU0_inst_ARready : std_logic;
   signal CPU0_inst_ARpayld : tARpayld;
   ----Read data
   signal CPU0_inst_Rvalid  : std_logic;
   signal CPU0_inst_Rready  : std_logic;
   signal CPU0_inst_Rpayld  : tRpayld;
   ----Write command
   signal CPU0_inst_AWvalid : std_logic;
   signal CPU0_inst_AWready : std_logic;
   signal CPU0_inst_AWpayld : tAWpayld;
   ----Write data
   signal CPU0_inst_Wvalid  : std_logic;
   signal CPU0_inst_Wready  : std_logic;
   signal CPU0_inst_Wpayld  : tWpayld;
   ----Write response
   signal CPU0_inst_Bvalid  : std_logic;
   signal CPU0_inst_Bready  : std_logic;
   signal CPU0_inst_Bpayld  : tBpayld;

   --Data Read channels
   ----Read command
   signal CPU0_data_ARvalid : std_logic;
   signal CPU0_data_ARready : std_logic;
   signal CPU0_data_ARpayld : tARpayld;
   ----Read data
   signal CPU0_data_Rvalid  : std_logic;
   signal CPU0_data_Rready  : std_logic;
   signal CPU0_data_Rpayld  : tRpayld;
   --Data Write channels
   ----Write command
   signal CPU0_data_AWvalid : std_logic;
   signal CPU0_data_AWready : std_logic;
   signal CPU0_data_AWpayld : tAWpayld;
   ----Write data
   signal CPU0_data_Wvalid  : std_logic;
   signal CPU0_data_Wready  : std_logic;
   signal CPU0_data_Wpayld  : tWpayld;
   ----Write response
   signal CPU0_data_Bvalid  : std_logic;
   signal CPU0_data_Bready  : std_logic;
   signal CPU0_data_Bpayld  : tBpayld;

   --I0
   --Read channels
   ----Read command
   signal B0_I0_ARvalid : std_logic;
   signal B0_I0_ARready : std_logic;
   signal B0_I0_ARpayld : tARpayld;
   ----Read data
   signal B0_I0_Rvalid  : std_logic;
   signal B0_I0_Rready  : std_logic;
   signal B0_I0_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B0_I0_AWvalid : std_logic;
   signal B0_I0_AWready : std_logic;
   signal B0_I0_AWpayld : tAWpayld;
   ----Write data
   signal B0_I0_Wvalid  : std_logic;
   signal B0_I0_Wready  : std_logic;
   signal B0_I0_Wpayld  : tWpayld;
   ----Write response
   signal B0_I0_Bvalid  : std_logic;
   signal B0_I0_Bready  : std_logic;
   signal B0_I0_Bpayld  : tBpayld;

   --D1
   --Read channels
   ----Read command
   signal B1_D1_ARvalid : std_logic;
   signal B1_D1_ARready : std_logic;
   signal B1_D1_ARpayld : tARpayld;
   ----Read data
   signal B1_D1_Rvalid  : std_logic;
   signal B1_D1_Rready  : std_logic;
   signal B1_D1_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B1_D1_AWvalid : std_logic;
   signal B1_D1_AWready : std_logic;
   signal B1_D1_AWpayld : tAWpayld;
   ----Write data
   signal B1_D1_Wvalid  : std_logic;
   signal B1_D1_Wready  : std_logic;
   signal B1_D1_Wpayld  : tWpayld;
   ----Write response
   signal B1_D1_Bvalid  : std_logic;
   signal B1_D1_Bready  : std_logic;
   signal B1_D1_Bpayld  : tBpayld;

   --D2
   --Read channels
   ----Read command
   signal B1_D2_ARvalid : std_logic;
   signal B1_D2_ARready : std_logic;
   signal B1_D2_ARpayld : tARpayld;
   ----Read data
   signal B1_D2_Rvalid  : std_logic;
   signal B1_D2_Rready  : std_logic;
   signal B1_D2_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B1_D2_AWvalid : std_logic;
   signal B1_D2_AWready : std_logic;
   signal B1_D2_AWpayld : tAWpayld;
   ----Write data
   signal B1_D2_Wvalid  : std_logic;
   signal B1_D2_Wready  : std_logic;
   signal B1_D2_Wpayld  : tWpayld;
   ----Write response
   signal B1_D2_Bvalid  : std_logic;
   signal B1_D2_Bready  : std_logic;
   signal B1_D2_Bpayld  : tBpayld;

   --D3
   --Read channels
   ----Read command
   signal B1_D3_ARvalid : std_logic;
   signal B1_D3_ARready : std_logic;
   signal B1_D3_ARpayld : tARpayld;
   ----Read data
   signal B1_D3_Rvalid  : std_logic;
   signal B1_D3_Rready  : std_logic;
   signal B1_D3_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B1_D3_AWvalid : std_logic;
   signal B1_D3_AWready : std_logic;
   signal B1_D3_AWpayld : tAWpayld;
   ----Write data
   signal B1_D3_Wvalid  : std_logic;
   signal B1_D3_Wready  : std_logic;
   signal B1_D3_Wpayld  : tWpayld;
   ----Write response
   signal B1_D3_Bvalid  : std_logic;
   signal B1_D3_Bready  : std_logic;
   signal B1_D3_Bpayld  : tBpayld;

   --D4
   --Read channels
   ----Read command
   signal B1_D4_ARvalid : std_logic;
   signal B1_D4_ARready : std_logic;
   signal B1_D4_ARpayld : tARpayld;
   ----Read data
   signal B1_D4_Rvalid  : std_logic;
   signal B1_D4_Rready  : std_logic;
   signal B1_D4_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B1_D4_AWvalid : std_logic;
   signal B1_D4_AWready : std_logic;
   signal B1_D4_AWpayld : tAWpayld;
   ----Write data
   signal B1_D4_Wvalid  : std_logic;
   signal B1_D4_Wready  : std_logic;
   signal B1_D4_Wpayld  : tWpayld;
   ----Write response
   signal B1_D4_Bvalid  : std_logic;
   signal B1_D4_Bready  : std_logic;
   signal B1_D4_Bpayld  : tBpayld;

   --D5
   --Read channels
   ----Read command
   signal B1_D5_ARvalid : std_logic;
   signal B1_D5_ARready : std_logic;
   signal B1_D5_ARpayld : tARpayld;
   ----Read data
   signal B1_D5_Rvalid  : std_logic;
   signal B1_D5_Rready  : std_logic;
   signal B1_D5_Rpayld  : tRpayld;
   --Write channels
   ----Write command
   signal B1_D5_AWvalid : std_logic;
   signal B1_D5_AWready : std_logic;
   signal B1_D5_AWpayld : tAWpayld;
   ----Write data
   signal B1_D5_Wvalid  : std_logic;
   signal B1_D5_Wready  : std_logic;
   signal B1_D5_Wpayld  : tWpayld;
   ----Write response
   signal B1_D5_Bvalid  : std_logic;
   signal B1_D5_Bready  : std_logic;
   signal B1_D5_Bpayld  : tBpayld;

   -- Signaux pour les interfaces externes des périphériques
   signal gpio_data_in  : std_logic_vector(31 downto 0);
   signal gpio_data_out : std_logic_vector(31 downto 0);
   signal copro_pixel_in : std_logic_vector(31 downto 0);
   signal copro_pixel_out : std_logic_vector(31 downto 0);
   signal uart_rx : std_logic;
   signal uart_tx : std_logic;

begin

   -- Instanciation du CPU RISC-V
   CPU0 : entity RISCV.RISCV32I
   generic map(
      PC_START_ADDRESS => PC_START_ADDRESS,
      SIMULATION       => SIMULATION,
      TRACE            => TRACE
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- Instruction channel
      inst_ARvalid => CPU0_inst_ARvalid,
      inst_ARready => CPU0_inst_ARready,
      inst_ARpayld => CPU0_inst_ARpayld,
      inst_Rvalid  => CPU0_inst_Rvalid,
      inst_Rready  => CPU0_inst_Rready,
      inst_Rpayld  => CPU0_inst_Rpayld,
      inst_AWvalid => CPU0_inst_AWvalid,
      inst_AWready => CPU0_inst_AWready,
      inst_AWpayld => CPU0_inst_AWpayld,
      inst_Wvalid  => CPU0_inst_Wvalid,
      inst_Wready  => CPU0_inst_Wready,
      inst_Wpayld  => CPU0_inst_Wpayld,
      inst_Bvalid  => CPU0_inst_Bvalid,
      inst_Bready  => CPU0_inst_Bready,
      inst_Bpayld  => CPU0_inst_Bpayld,
      -- Data channel
      data_ARvalid => CPU0_data_ARvalid,
      data_ARready => CPU0_data_ARready,
      data_ARpayld => CPU0_data_ARpayld,
      data_Rvalid  => CPU0_data_Rvalid,
      data_Rready  => CPU0_data_Rready,
      data_Rpayld  => CPU0_data_Rpayld,
      data_AWvalid => CPU0_data_AWvalid,
      data_AWready => CPU0_data_AWready,
      data_AWpayld => CPU0_data_AWpayld,
      data_Wvalid  => CPU0_data_Wvalid,
      data_Wready  => CPU0_data_Wready,
      data_Wpayld  => CPU0_data_Wpayld,
      data_Bvalid  => CPU0_data_Bvalid,
      data_Bready  => CPU0_data_Bready,
      data_Bpayld  => CPU0_data_Bpayld
   );

   -- Bus B0 (1 vers 16) pour les instructions
   B0 : entity soc.axi4_interconnect_1x16
   generic map(
      SIMULATION => SIMULATION
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- Initiator (CPU Instruction)
      I0_ARvalid => CPU0_inst_ARvalid,
      I0_ARready => CPU0_inst_ARready,
      I0_ARpayld => CPU0_inst_ARpayld,
      I0_Rvalid  => CPU0_inst_Rvalid,
      I0_Rready  => CPU0_inst_Rready,
      I0_Rpayld  => CPU0_inst_Rpayld,
      I0_AWvalid => CPU0_inst_AWvalid,
      I0_AWready => CPU0_inst_AWready,
      I0_AWpayld => CPU0_inst_AWpayld,
      I0_Wvalid  => CPU0_inst_Wvalid,
      I0_Wready  => CPU0_inst_Wready,
      I0_Wpayld  => CPU0_inst_Wpayld,
      I0_Bvalid  => CPU0_inst_Bvalid,
      I0_Bready  => CPU0_inst_Bready,
      I0_Bpayld  => CPU0_inst_Bpayld,
      -- Targets
      T0_ARvalid => B0_I0_ARvalid,
      T0_ARready => B0_I0_ARready,
      T0_ARpayld => B0_I0_ARpayld,
      T0_Rvalid  => B0_I0_Rvalid,
      T0_Rready  => B0_I0_Rready,
      T0_Rpayld  => B0_I0_Rpayld,
      T0_AWvalid => B0_I0_AWvalid,
      T0_AWready => B0_I0_AWready,
      T0_AWpayld => B0_I0_AWpayld,
      T0_Wvalid  => B0_I0_Wvalid,
      T0_Wready  => B0_I0_Wready,
      T0_Wpayld  => B0_I0_Wpayld,
      T0_Bvalid  => B0_I0_Bvalid,
      T0_Bready  => B0_I0_Bready,
      T0_Bpayld  => B0_I0_Bpayld,
      -- Les autres targets (T1 à T15) non connectées
      T1_ARready => open, T1_Rvalid => '0', T1_Rpayld => (others => (others => '0')),
      T2_ARready => open, T2_Rvalid => '0', T2_Rpayld => (others => (others => '0')),
      -- ... (T3 à T15 similaires)
      others => (others => (others => '0'))
   );

   -- Bus B1 (1 vers 16) pour les données
   B1 : entity soc.axi4_interconnect_1x16
   generic map(
      SIMULATION => SIMULATION
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- Initiator (CPU Data)
      I0_ARvalid => CPU0_data_ARvalid,
      I0_ARready => CPU0_data_ARready,
      I0_ARpayld => CPU0_data_ARpayld,
      I0_Rvalid  => CPU0_data_Rvalid,
      I0_Rready  => CPU0_data_Rready,
      I0_Rpayld  => CPU0_data_Rpayld,
      I0_AWvalid => CPU0_data_AWvalid,
      I0_AWready => CPU0_data_AWready,
      I0_AWpayld => CPU0_data_AWpayld,
      I0_Wvalid  => CPU0_data_Wvalid,
      I0_Wready  => CPU0_data_Wready,
      I0_Wpayld  => CPU0_data_Wpayld,
      I0_Bvalid  => CPU0_data_Bvalid,
      I0_Bready  => CPU0_data_Bready,
      I0_Bpayld  => CPU0_data_Bpayld,
      -- Targets
      T0_ARvalid => B1_D1_ARvalid,
      T0_ARready => B1_D1_ARready,
      T0_ARpayld => B1_D1_ARpayld,
      T0_Rvalid  => B1_D1_Rvalid,
      T0_Rready  => B1_D1_Rready,
      T0_Rpayld  => B1_D1_Rpayld,
      T0_AWvalid => B1_D1_AWvalid,
      T0_AWready => B1_D1_AWready,
      T0_AWpayld => B1_D1_AWpayld,
      T0_Wvalid  => B1_D1_Wvalid,
      T0_Wready  => B1_D1_Wready,
      T0_Wpayld  => B1_D1_Wpayld,
      T0_Bvalid  => B1_D1_Bvalid,
      T0_Bready  => B1_D1_Bready,
      T0_Bpayld  => B1_D1_Bpayld,

      T1_ARvalid => B1_D2_ARvalid,
      T1_ARready => B1_D2_ARready,
      T1_ARpayld => B1_D2_ARpayld,
      T1_Rvalid  => B1_D2_Rvalid,
      T1_Rready  => B1_D2_Rready,
      T1_Rpayld  => B1_D2_Rpayld,
      T1_AWvalid => B1_D2_AWvalid,
      T1_AWready => B1_D2_AWready,
      T1_AWpayld => B1_D2_AWpayld,
      T1_Wvalid  => B1_D2_Wvalid,
      T1_Wready  => B1_D2_Wready,
      T1_Wpayld  => B1_D2_Wpayld,
      T1_Bvalid  => B1_D2_Bvalid,
      T1_Bready  => B1_D2_Bready,
      T1_Bpayld  => B1_D2_Bpayld,

      T2_ARvalid => B1_D3_ARvalid,
      T2_ARready => B1_D3_ARready,
      T2_ARpayld => B1_D3_ARpayld,
      T2_Rvalid  => B1_D3_Rvalid,
      T2_Rready  => B1_D3_Rready,
      T2_Rpayld  => B1_D3_Rpayld,
      T2_AWvalid => B1_D3_AWvalid,
      T2_AWready => B1_D3_AWready,
      T2_AWpayld => B1_D3_AWpayld,
      T2_Wvalid  => B1_D3_Wvalid,
      T2_Wready  => B1_D3_Wready,
      T2_Wpayld  => B1_D3_Wpayld,
      T2_Bvalid  => B1_D3_Bvalid,
      T2_Bready  => B1_D3_Bready,
      T2_Bpayld  => B1_D3_Bpayld,

      T3_ARvalid => B1_D4_ARvalid,
      T3_ARready => B1_D4_ARready,
      T3_ARpayld => B1_D4_ARpayld,
      T3_Rvalid  => B1_D4_Rvalid,
      T3_Rready  => B1_D4_Rready,
      T3_Rpayld  => B1_D4_Rpayld,
      T3_AWvalid => B1_D4_AWvalid,
      T3_AWready => B1_D4_AWready,
      T3_AWpayld => B1_D4_AWpayld,
      T3_Wvalid  => B1_D4_Wvalid,
      T3_Wready  => B1_D4_Wready,
      T3_Wpayld  => B1_D4_Wpayld,
      T3_Bvalid  => B1_D4_Bvalid,
      T3_Bready  => B1_D4_Bready,
      T3_Bpayld  => B1_D4_Bpayld,

      T4_ARvalid => B1_D5_ARvalid,
      T4_ARready => B1_D5_ARready,
      T4_ARpayld => B1_D5_ARpayld,
      T4_Rvalid  => B1_D5_Rvalid,
      T4_Rready  => B1_D5_Rready,
      T4_Rpayld  => B1_D5_Rpayld,
      T4_AWvalid => B1_D5_AWvalid,
      T4_AWready => B1_D5_AWready,
      T4_AWpayld => B1_D5_AWpayld,
      T4_Wvalid  => B1_D5_Wvalid,
      T4_Wready  => B1_D5_Wready,
      T4_Wpayld  => B1_D5_Wpayld,
      T4_Bvalid  => B1_D5_Bvalid,
      T4_Bready  => B1_D5_Bready,
      T4_Bpayld  => B1_D5_Bpayld,

      -- Les autres targets (T5 à T15) non connectées
      T5_ARready => open, T5_Rvalid => '0', T5_Rpayld => (others => (others => '0')),
      T6_ARready => open, T6_Rvalid => '0', T6_Rpayld => (others => (others => '0')),
      -- ... (T7 à T15 similaires)
      others => (others => (others => '0'))
   );

   -- ROM (D1)
   D1 : entity memory.rom
   generic map(
      SIMULATION => SIMULATION,
      FILE_NAME  => PROGRAM_FILE_NAME
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- AXI target interface
      ARvalid  => B0_I0_ARvalid,
      ARready  => B0_I0_ARready,
      ARpayld  => B0_I0_ARpayld,
      Rvalid   => B0_I0_Rvalid,
      Rready   => B0_I0_Rready,
      Rpayld   => B0_I0_Rpayld,
      AWvalid  => B0_I0_AWvalid,
      AWready  => B0_I0_AWready,
      AWpayld  => B0_I0_AWpayld,
      Wvalid   => B0_I0_Wvalid,
      Wready   => B0_I0_Wready,
      Wpayld   => B0_I0_Wpayld,
      Bvalid   => B0_I0_Bvalid,
      Bready   => B0_I0_Bready,
      Bpayld   => B0_I0_Bpayld
   );

   -- RAM (D2)
   D2 : entity memory.ram
   generic map(
      SIMULATION => SIMULATION,
      FILE_NAME  => CONSTANTS_FILE_NAME
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- AXI target interface
      ARvalid  => B1_D2_ARvalid,
      ARready  => B1_D2_ARready,
      ARpayld  => B1_D2_ARpayld,
      Rvalid   => B1_D2_Rvalid,
      Rready   => B1_D2_Rready,
      Rpayld   => B1_D2_Rpayld,
      AWvalid  => B1_D2_AWvalid,
      AWready  => B1_D2_AWready,
      AWpayld  => B1_D2_AWpayld,
      Wvalid   => B1_D2_Wvalid,
      Wready   => B1_D2_Wready,
      Wpayld   => B1_D2_Wpayld,
      Bvalid   => B1_D2_Bvalid,
      Bready   => B1_D2_Bready,
      Bpayld   => B1_D2_Bpayld
   );

   -- UART (D3)
   D3 : entity uart.uart_axi
   generic map(
      SIMULATION => SIMULATION
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- AXI target interface
      ARvalid  => B1_D3_ARvalid,
      ARready  => B1_D3_ARready,
      ARpayld  => B1_D3_ARpayld,
      Rvalid   => B1_D3_Rvalid,
      Rready   => B1_D3_Rready,
      Rpayld   => B1_D3_Rpayld,
      AWvalid  => B1_D3_AWvalid,
      AWready  => B1_D3_AWready,
      AWpayld  => B1_D3_AWpayld,
      Wvalid   => B1_D3_Wvalid,
      Wready   => B1_D3_Wready,
      Wpayld   => B1_D3_Wpayld,
      Bvalid   => B1_D3_Bvalid,
      Bready   => B1_D3_Bready,
      Bpayld   => B1_D3_Bpayld,
      -- External interface
      rx       => uart_rx,
      tx       => uart_tx
   );

   -- GPIO (D4)
   D4 : entity gpio.gpio_axi
   generic map(
      SIMULATION => SIMULATION
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- AXI target interface
      ARvalid  => B1_D4_ARvalid,
      ARready  => B1_D4_ARready,
      ARpayld  => B1_D4_ARpayld,
      Rvalid   => B1_D4_Rvalid,
      Rready   => B1_D4_Rready,
      Rpayld   => B1_D4_Rpayld,
      AWvalid  => B1_D4_AWvalid,
      AWready  => B1_D4_AWready,
      AWpayld  => B1_D4_AWpayld,
      Wvalid   => B1_D4_Wvalid,
      Wready   => B1_D4_Wready,
      Wpayld   => B1_D4_Wpayld,
      Bvalid   => B1_D4_Bvalid,
      Bready   => B1_D4_Bready,
      Bpayld   => B1_D4_Bpayld,
      -- External interface
      data_in  => gpio_data_in,
      data_out => gpio_data_out
   );

   -- COPRO (D5)
   D5 : entity copro.copro_axi
   generic map(
      SIMULATION => SIMULATION
   )
   port map(
      reset    => reset,
      clk      => clk,
      enable   => enable,
      -- AXI target interface
      ARvalid  => B1_D5_ARvalid,
      ARready  => B1_D5_ARready,
      ARpayld  => B1_D5_ARpayld,
      Rvalid   => B1_D5_Rvalid,
      Rready   => B1_D5_Rready,
      Rpayld   => B1_D5_Rpayld,
      AWvalid  => B1_D5_AWvalid,
      AWready  => B1_D5_AWready,
      AWpayld  => B1_D5_AWpayld,
      Wvalid   => B1_D5_Wvalid,
      Wready   => B1_D5_Wready,
      Wpayld   => B1_D5_Wpayld,
      Bvalid   => B1_D5_Bvalid,
      Bready   => B1_D5_Bready,
      Bpayld   => B1_D5_Bpayld,
      -- External interface
      pixel_in  => copro_pixel_in,
      pixel_out => copro_pixel_out
   );

   -- Connexions des signaux externes (exemples)
   -- Ces signaux devraient être connectés aux ports de l'entité system
   -- Pour l'instant, nous les laissons ouverts ou avec des valeurs par défaut
   gpio_data_in <= (others => '0');
   copro_pixel_in <= (others => '0');
   uart_rx <= '1'; -- RX au repos

end a;