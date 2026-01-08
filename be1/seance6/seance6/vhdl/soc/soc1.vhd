library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_components.all;

library soc;
use soc.pack_soc_components.all;

entity soc1 is
   generic(
      PC_START_ADDRESS    : std_logic_vector(32-1 downto 0) := x"0000_0000";
      TRACE               : boolean                         := false;
      PROGRAM_FILE_NAME   : string                          := "I0.mem";
      CONSTANTS_FILE_NAME : string                          := "D0.mem"
   );
   port(
      reset : in std_logic;
      clk   : in std_logic
   );
end entity;

architecture a of soc1 is

   --System
   signal B0_bus_error    : std_logic; 
   signal B1_bus_error    : std_logic; 

   --CPU
   ----Instructions Bus 
   signal CPU_IAddr       : std_logic_vector(32-1 downto 2); 
   signal CPU_IData       : std_logic_vector(32-1 downto 0); 
   ----Data Bus
   signal CPU_DBE         : std_logic_vector( 4-1 downto 0);
   signal CPU_DAddr       : std_logic_vector(32-1 downto 2); 
   signal CPU_DRead       : std_logic;
   signal CPU_DWrite      : std_logic;
   signal CPU_DData_out   : std_logic_vector(32-1 downto 0);
   signal CPU_DData_in    : std_logic_vector(32-1 downto 0);

   --I0
   signal I0_IAddr        : std_logic_vector(32-1 downto 2); 
   signal I0_IData        : std_logic_vector(32-1 downto 0); 

   --D0
   signal D0_DAddr        : std_logic_vector(32-1 downto 2); 
   signal D0_DData_rd     : std_logic_vector(32-1 downto 0);
   
   --D1
   signal D1_DBE          : std_logic_vector( 4-1 downto 0);
   signal D1_DAddr        : std_logic_vector(32-1 downto 2); 
   signal D1_DRead        : std_logic;
   signal D1_DWrite       : std_logic;
   signal D1_DData_wr     : std_logic_vector(32-1 downto 0);
   signal D1_DData_rd     : std_logic_vector(32-1 downto 0);

begin

   --Compléter ici...
   
end a;
