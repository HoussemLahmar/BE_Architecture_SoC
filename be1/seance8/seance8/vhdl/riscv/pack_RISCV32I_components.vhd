library ieee;
use ieee.std_logic_1164.all;

library riscv;
use riscv.pack_RISCV32I_types.all;

library soc;
use soc.pack_axi_types.all;

package pack_RISCV32I_components is

   component RegBank
      port(
         --Contrôles
         reset        : in  std_logic;
         clk          : in  std_logic;
         enable       : in  std_logic;
         --Ports de lecture
         address_out1 : in  std_logic_vector( 5-1 downto 0);
         data_out1    : out std_logic_vector(32-1 downto 0);
         address_out2 : in  std_logic_vector( 5-1 downto 0);
         data_out2    : out std_logic_vector(32-1 downto 0);
         --Port d'écriture
         wr           : in  std_logic;
         address_in   : in  std_logic_vector( 5-1 downto 0);
         data_in      : in  std_logic_vector(32-1 downto 0)
      );
   end component;

   component ALU
      port(
         op    : in  toperation;
         a     : in  std_logic_vector(32-1 downto 0);
         b     : in  std_logic_vector(32-1 downto 0);
         c     : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component BE_generator
      port(
         inst    : in  std_logic_vector(32-1 downto 0);
         address : in  std_logic_vector( 2-1 downto 0);
         BE      : out std_logic_vector( 4-1 downto 0)
      );
   end component;

   component input_data_manager
      port(
         inst     : in  std_logic_vector(32-1 downto 0);
         BE       : in  std_logic_vector( 4-1 downto 0);
         data_in  : in  std_logic_vector(32-1 downto 0);
         data_out : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component output_data_manager
      port(
         inst     : in  std_logic_vector(32-1 downto 0);
         data_in  : in  std_logic_vector(32-1 downto 0);
         data_out : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component decoder
      port(
         inst : in  std_logic_vector(32-1 downto 0);
         rs1a : out std_logic_vector( 5-1 downto 0);
         rs2a : out std_logic_vector( 5-1 downto 0);
         rda  : out std_logic_vector( 5-1 downto 0);
         immI : out std_logic_vector(32-1 downto 0);
         immS : out std_logic_vector(32-1 downto 0);
         immB : out std_logic_vector(32-1 downto 0);
         immU : out std_logic_vector(32-1 downto 0);
         immJ : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component controller
      port(
         inst          : in  std_logic_vector(32-1 downto 0);
         C             : in  std_logic_vector(32-1 downto 0);
         decoded_inst  : out tinstruction;
         reg_write     : out std_logic;
         PCrs1d_select : out integer range 0 to 1;
         imm4BJI_select: out integer range 0 to 3;
         A_select      : out integer range 0 to 1;
         B_select      : out integer range 0 to 4;
         op            : out toperation;
         data_write    : out std_logic;
         data_read     : out std_logic;
         rdd_select    : out integer range 0 to 1
      );
   end component;
   
   component trace_generator
      port(
         reset  : in  std_logic;
         clk    : in  std_logic;
         enable : in  std_logic;
         PC     : in  std_logic_vector(32-1 downto 0);
         inst   : in  std_logic_vector
      );
   end component;

   component RISCV32I_core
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
   end component;

   component RISCV32I_core_axi
      generic(
         PC_START_ADDRESS : std_logic_vector(32-1 downto 0);
         TRACE            : boolean := false
      );
      port(
         --Controls
         reset    : in  std_logic;
         clk      : in  std_logic; 
         enable   : in  std_logic;

         --Instruction channels
         ----Read command
         iARvalid : out std_logic; 
         iARready : in  std_logic;
         iARpayld : out tARpayld; 
         ----Read data
         iRvalid  : in  std_logic; 
         iRready  : out std_logic;
         iRpayld  : in  tRpayld;
         
         ----Write command
         iAWvalid : out std_logic; 
         iAWready : in  std_logic; 
         iAWpayld : out tAWpayld;
         ----Write data
         iWvalid  : out std_logic; 
         iWready  : in  std_logic; 
         iWpayld  : out tWpayld;
         ----Write response
         iBvalid  : in  std_logic; 
         iBready  : out std_logic; 
         iBpayld  : in  tBpayld;
         
         --Data Read channels
         ----Read command
         dARvalid : out std_logic; 
         dARready : in  std_logic; 
         dARpayld : out tARpayld;
         ----Read data
         dRvalid  : in  std_logic; 
         dRready  : out std_logic; 
         dRpayld  : in  tRpayld;
         
         --Data Write channels
         ----Write command
         dAWvalid : out std_logic; 
         dAWready : in  std_logic; 
         dAWpayld : out tAWpayld;
         ----Write data
         dWvalid  : out std_logic; 
         dWready  : in  std_logic; 
         dWpayld  : out tWpayld;
         ----Write response
         dBvalid  : in  std_logic; 
         dBready  : out std_logic; 
         dBpayld  : in  tBpayld
      );
   end component;

end package;

