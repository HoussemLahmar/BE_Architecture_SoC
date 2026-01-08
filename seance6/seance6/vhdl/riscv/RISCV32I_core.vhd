library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;
use RISCV.pack_RISCV32I_components.all;

entity RISCV32I_core is
   generic(
      PC_START_ADDRESS : std_logic_vector(32-1 downto 0) := x"0000_0000";
      TRACE            : boolean                         := false
   );
   port(
      --Controls
      reset       : in  std_logic;
      clk         : in  std_logic; 
      enable_PC   : in  std_logic;
      enable_RB   : in  std_logic;
      --Instructions Bus 
      IAddr       : out std_logic_vector(32-1 downto 2); 
      IData       : in  std_logic_vector(32-1 downto 0); 
      --Data Bus
      DBE         : out std_logic_vector( 4-1 downto 0);
      DAddr       : out std_logic_vector(32-1 downto 2); 
      DRead       : out std_logic;
      DWrite      : out std_logic;
      DData_out   : out std_logic_vector(32-1 downto 0);
      DData_in    : in  std_logic_vector(32-1 downto 0)
   );
end entity;

architecture a of RISCV32I_core is

   signal decoded_inst   : tinstruction;
   signal PC             : std_logic_vector(32-1 downto 0);
   signal NPC            : std_logic_vector(32-1 downto 0);
   signal inst           : std_logic_vector(32-1 downto 0);
   signal rs1a           : std_logic_vector( 5-1 downto 0);
   signal rs1d           : std_logic_vector(32-1 downto 0);
   signal rs2a           : std_logic_vector( 5-1 downto 0);
   signal rs2d           : std_logic_vector(32-1 downto 0);
   signal rda            : std_logic_vector( 5-1 downto 0);
   signal rdd            : std_logic_vector(32-1 downto 0);
   signal rdd_select     : integer range 0 to 1;
   signal immI           : std_logic_vector(32-1 downto 0);
   signal immS           : std_logic_vector(32-1 downto 0);
   signal immB           : std_logic_vector(32-1 downto 0);
   signal immU           : std_logic_vector(32-1 downto 0);
   signal immJ           : std_logic_vector(32-1 downto 0);

   signal reg_write      : std_logic;
   
   signal PCrs1d_select  : integer range 0 to 1;
   signal PCrs1d         : std_logic_vector(32-1 downto 0);

   signal imm4BJI_select : integer range 0 to 3;
   signal imm4BJI        : std_logic_vector(32-1 downto 0);

   signal A_select       : integer range 0 to 1;
   signal A              : std_logic_vector(32-1 downto 0);

   signal B_select       : integer range 0 to 4;
   signal B              : std_logic_vector(32-1 downto 0);
   
   signal op             : toperation;
   signal C              : std_logic_vector(32-1 downto 0);

   signal BE             : std_logic_vector( 4-1 downto 0);
   signal data_out       : std_logic_vector(32-1 downto 0);
   signal data_in        : std_logic_vector(32-1 downto 0);
   signal data_in1       : std_logic_vector(32-1 downto 0);
   
   signal addr           : std_logic_vector(32-1 downto 0);
   signal result         : std_logic_vector(32-1 downto 0);

   signal data_read      : std_logic;
   signal data_write     : std_logic;

begin


   --Compléter avec votre propre code ici

-- synthesis translate_off

   S0 : if (TRACE) generate

         --Trace generator
         S0_TRACE : trace_generator
         port map(
            reset  => reset,
            clk    => clk,
            enable => enable_PC,
            PC     => PC,
            inst   => inst
         );

   end generate;

-- synthesis translate_on

end a;
