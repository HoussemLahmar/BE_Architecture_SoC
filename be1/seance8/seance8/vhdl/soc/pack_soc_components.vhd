library ieee;
use ieee.std_logic_1164.all;

library soc;
use soc.pack_axi_types.all;

package pack_soc_components is

   component ibus
      port(
         --Master interface
         Master_IAddr : in  std_logic_vector(32-1 downto 2); 
         Master_IData : out std_logic_vector(32-1 downto 0);
         --Slave interface
         Slave_IAddr  : out std_logic_vector(32-1 downto 2); 
         Slave_IData  : in  std_logic_vector(32-1 downto 0);
         --Others
         bus_error    : out std_logic
      );
   end component;

   component dbus
      port(
         --Master
         Master_DBE        : in  std_logic_vector( 4-1 downto 0);
         Master_DAddr      : in  std_logic_vector(32-1 downto 2); 
         Master_DRead      : in  std_logic;
         Master_DWrite     : in  std_logic;
         Master_DData_wr   : in  std_logic_vector(32-1 downto 0);
         Master_DData_rd   : out std_logic_vector(32-1 downto 0);
         --Slave 0
         slave0_DBE        : out std_logic_vector( 4-1 downto 0);
         slave0_DAddr      : out std_logic_vector(32-1 downto 2); 
         slave0_DRead      : out std_logic;
         slave0_DWrite     : out std_logic;
         slave0_DData_wr   : out std_logic_vector(32-1 downto 0);
         slave0_DData_rd   : in  std_logic_vector(32-1 downto 0);
         --Slave 1
         slave1_DBE        : out std_logic_vector( 4-1 downto 0);
         slave1_DAddr      : out std_logic_vector(32-1 downto 2); 
         slave1_DRead      : out std_logic;
         slave1_DWrite     : out std_logic;
         slave1_DData_wr   : out std_logic_vector(32-1 downto 0);
         slave1_DData_rd   : in  std_logic_vector(32-1 downto 0);
         --Others
         bus_error         : out std_logic
      );
   end component;

   component ROM_2pNx4
      generic(
         N         : integer;
         FILE_NAME : string
      );
      port(
         address : in  std_logic_vector(32-1 downto 2);
         data    : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component ROM_2pNx4s
      generic(
         N         : integer;
         FILE_NAME : string :="none"
      );
      port(
          reset   : in  std_logic;
          clk     : in  std_logic;
          address : in  std_logic_vector(32-1 downto 2);
          data    : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component ROM_2pNx4s_axi
      generic(
         N         : integer;
         FILE_NAME : string :="none"
      );
      port(
         --Controls
         reset    : in  std_logic;
         clk      : in  std_logic; 
         enable   : in  std_logic;
         --Target
         ------Read command
         ARvalid  : in  std_logic; 
         ARready  : out std_logic; 
         ARpayld  : in  tARpayld;
         ------Read data
         Rvalid   : out std_logic; 
         Rready   : in  std_logic; 
         Rpayld   : out tRpayld;
         --Data Write channel
         ----Write command
         AWvalid  : in  std_logic; 
         AWready  : out std_logic; 
         AWpayld  : in  tAWpayld;
         ------Write data
         Wvalid   : in  std_logic; 
         Wready   : out std_logic; 
         Wpayld   : in  tWpayld;
         ------Write response
         Bvalid   : out std_logic; 
         Bready   : in  std_logic; 
         Bpayld   : out tBpayld
      );
   end component;

   component RAM_2pNx4
      generic(
         N         : integer
      );
      port(
         clk      : in  std_logic;
         RnW      : in  std_logic;
         address  : in  std_logic_vector(32-1 downto 2);
         BE       : in  std_logic_vector( 4-1 downto 0);
         data_in  : in  std_logic_vector(32-1 downto 0);
         data_out : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component RAM_2pNx4s
      generic(
         N       : integer
      );
      port(
         reset    : in  std_logic;
         clk      : in  std_logic;
         RnW      : in  std_logic;
         address  : in  std_logic_vector(32-1 downto 2);
         BE       : in  std_logic_vector( 4-1 downto 0);
         data_in  : in  std_logic_vector(32-1 downto 0);
         data_out : out std_logic_vector(32-1 downto 0)
      );
   end component;

   component RAM_2pNx4s_axi
      generic(
         N         : integer
      );
      port(
         --Controls
         reset    : in  std_logic;
         clk      : in  std_logic; 
         enable   : in  std_logic;
         --Target
         ------Read command
         ARvalid  : in  std_logic; 
         ARready  : out std_logic; 
         ARpayld  : in  tARpayld;
         ------Read data
         Rvalid   : out std_logic; 
         Rready   : in  std_logic; 
         Rpayld   : out tRpayld;
         --Data Write channel
         ----Write command
         AWvalid  : in  std_logic; 
         AWready  : out std_logic; 
         AWpayld  : in  tAWpayld;
         ------Write data
         Wvalid   : in  std_logic; 
         Wready   : out std_logic; 
         Wpayld   : in  tWpayld;
         ------Write response
         Bvalid   : out std_logic; 
         Bready   : in  std_logic; 
         Bpayld   : out tBpayld
      );
   end component;

   component bus_axi_1x16
      port(
         --Controls
         reset      : in  std_logic;
         clk        : in  std_logic; 
         enable     : in  std_logic;
         --Target
         ----Data Read channel
         ------Read command
         T_ARvalid  : in  std_logic; 
         T_ARready  : out std_logic; 
         T_ARpayld  : in  tARpayld;
         ------Read data
         T_Rvalid   : out std_logic; 
         T_Rready   : in  std_logic; 
         T_Rpayld   : out tRpayld;
         --Data Write channel
         ----Write command
         T_AWvalid  : in  std_logic; 
         T_AWready  : out std_logic; 
         T_AWpayld  : in  tAWpayld;
         ------Write data
         T_Wvalid   : in  std_logic; 
         T_Wready   : out std_logic; 
         T_Wpayld   : in  tWpayld;
         ------Write response
         T_Bvalid   : out std_logic; 
         T_Bready   : in  std_logic; 
         T_Bpayld   : out tBpayld;
         --Initiators
         ----Data Read channel
         ------Read command
         I0_ARvalid, I1_ARvalid, I2_ARvalid, I3_ARvalid, I4_ARvalid, I5_ARvalid, I6_ARvalid, I7_ARvalid, I8_ARvalid, I9_ARvalid, I10_ARvalid, I11_ARvalid, I12_ARvalid, I13_ARvalid, I14_ARvalid, I15_ARvalid : out std_logic; 
         I0_ARready, I1_ARready, I2_ARready, I3_ARready, I4_ARready, I5_ARready, I6_ARready, I7_ARready, I8_ARready, I9_ARready, I10_ARready, I11_ARready, I12_ARready, I13_ARready, I14_ARready, I15_ARready : in  std_logic := '1'; 
         I0_ARpayld, I1_ARpayld, I2_ARpayld, I3_ARpayld, I4_ARpayld, I5_ARpayld, I6_ARpayld, I7_ARpayld, I8_ARpayld, I9_ARpayld, I10_ARpayld, I11_ARpayld, I12_ARpayld, I13_ARpayld, I14_ARpayld, I15_ARpayld : out tARpayld;
         ------Read data
         I0_Rvalid , I1_Rvalid , I2_Rvalid , I3_Rvalid , I4_Rvalid , I5_Rvalid , I6_Rvalid , I7_Rvalid , I8_Rvalid , I9_Rvalid , I10_Rvalid , I11_Rvalid , I12_Rvalid , I13_Rvalid , I14_Rvalid , I15_Rvalid  : in  std_logic := '0'; 
         I0_Rready , I1_Rready , I2_Rready , I3_Rready , I4_Rready , I5_Rready , I6_Rready , I7_Rready , I8_Rready , I9_Rready , I10_Rready , I11_Rready , I12_Rready , I13_Rready , I14_Rready , I15_Rready  : out std_logic; 
         I0_Rpayld , I1_Rpayld , I2_Rpayld , I3_Rpayld , I4_Rpayld , I5_Rpayld , I6_Rpayld , I7_Rpayld , I8_Rpayld , I9_Rpayld , I10_Rpayld , I11_Rpayld , I12_Rpayld , I13_Rpayld , I14_Rpayld , I15_Rpayld  : in  tRpayld   := dummyRpayld;
         ----Data Write channel
         ------Write command
         I0_AWvalid, I1_AWvalid, I2_AWvalid, I3_AWvalid, I4_AWvalid, I5_AWvalid, I6_AWvalid, I7_AWvalid, I8_AWvalid, I9_AWvalid, I10_AWvalid, I11_AWvalid, I12_AWvalid, I13_AWvalid, I14_AWvalid, I15_AWvalid : out std_logic; 
         I0_AWready, I1_AWready, I2_AWready, I3_AWready, I4_AWready, I5_AWready, I6_AWready, I7_AWready, I8_AWready, I9_AWready, I10_AWready, I11_AWready, I12_AWready, I13_AWready, I14_AWready, I15_AWready : in  std_logic := '1'; 
         I0_AWpayld, I1_AWpayld, I2_AWpayld, I3_AWpayld, I4_AWpayld, I5_AWpayld, I6_AWpayld, I7_AWpayld, I8_AWpayld, I9_AWpayld, I10_AWpayld, I11_AWpayld, I12_AWpayld, I13_AWpayld, I14_AWpayld, I15_AWpayld : out tAWpayld;
         ------Write data
         I0_Wvalid , I1_Wvalid , I2_Wvalid , I3_Wvalid , I4_Wvalid , I5_Wvalid , I6_Wvalid , I7_Wvalid , I8_Wvalid , I9_Wvalid , I10_Wvalid , I11_Wvalid , I12_Wvalid , I13_Wvalid , I14_Wvalid , I15_Wvalid  : out std_logic; 
         I0_Wready , I1_Wready , I2_Wready , I3_Wready , I4_Wready , I5_Wready , I6_Wready , I7_Wready , I8_Wready , I9_Wready , I10_Wready , I11_Wready , I12_Wready , I13_Wready , I14_Wready , I15_Wready  : in  std_logic := '1'; 
         I0_Wpayld , I1_Wpayld , I2_Wpayld , I3_Wpayld , I4_Wpayld , I5_Wpayld , I6_Wpayld , I7_Wpayld , I8_Wpayld , I9_Wpayld , I10_Wpayld , I11_Wpayld , I12_Wpayld , I13_Wpayld , I14_Wpayld , I15_Wpayld  : out tWpayld;
         ------Write response
         I0_Bvalid , I1_Bvalid , I2_Bvalid , I3_Bvalid , I4_Bvalid , I5_Bvalid , I6_Bvalid , I7_Bvalid , I8_Bvalid , I9_Bvalid , I10_Bvalid , I11_Bvalid , I12_Bvalid , I13_Bvalid , I14_Bvalid , I15_Bvalid  : in  std_logic := '0'; 
         I0_Bready , I1_Bready , I2_Bready , I3_Bready , I4_Bready , I5_Bready , I6_Bready , I7_Bready , I8_Bready , I9_Bready , I10_Bready , I11_Bready , I12_Bready , I13_Bready , I14_Bready , I15_Bready  : out std_logic; 
         I0_Bpayld , I1_Bpayld , I2_Bpayld , I3_Bpayld , I4_Bpayld , I5_Bpayld , I6_Bpayld , I7_Bpayld , I8_Bpayld , I9_Bpayld , I10_Bpayld , I11_Bpayld , I12_Bpayld , I13_Bpayld , I14_Bpayld , I15_Bpayld  : in  tBpayld   := dummyBpayld
      );
   end component;

   component soc1
      generic(
         PC_START_ADDRESS    : std_logic_vector(32-1 downto 0) := x"0000_0000";
         TRACE               : boolean                         := false;
         PROGRAM_FILE_NAME   : string                          := "I0.mem";
         CONSTANTS_FILE_NAME : string                          := "D0.mem"
      );
      port(
         reset  : in std_logic;
         clk    : in std_logic
      );
   end component;

   component soc2
      generic(
         PC_START_ADDRESS    : std_logic_vector(32-1 downto 0) := x"0000_0000";
         TRACE               : boolean                         := false;
         PROGRAM_FILE_NAME   : string                          := "I0.mem";
         CONSTANTS_FILE_NAME : string                          := "D0.mem"
      );
      port(
         reset  : in std_logic;
         clk    : in std_logic;
         enable : in  std_logic
      );
   end component;

end package;