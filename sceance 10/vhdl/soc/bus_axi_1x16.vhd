library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library soc;
use soc.pack_axi_types.all;

entity bus_axi_1x16 is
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
end entity;

architecture a of bus_axi_1x16 is
  
   signal segment_tmp : integer range 0 to 15;
   signal segment_reg : integer range 0 to 15;
   signal segment     : integer range 0 to 15; 

   ----Data Read channel
   ------Read command
   signal I_ARvalid   : std_logic_vector(0 to 16-1); 
   signal I_ARready   : std_logic_vector(0 to 16-1); 
   signal I_ARpayld   : tARpayld_vector (0 to 16-1);
   ------Read data                       
   signal I_Rvalid    : std_logic_vector(0 to 16-1); 
   signal I_Rready    : std_logic_vector(0 to 16-1); 
   signal I_Rpayld    : tRpayld_vector  (0 to 16-1);
   ----Data Write channel                
   ------Write command                   
   signal I_AWvalid   : std_logic_vector(0 to 16-1); 
   signal I_AWready   : std_logic_vector(0 to 16-1); 
   signal I_AWpayld   : tAWpayld_vector (0 to 16-1);
   ------Write data                      
   signal I_Wvalid    : std_logic_vector(0 to 16-1); 
   signal I_Wready    : std_logic_vector(0 to 16-1); 
   signal I_Wpayld    : tWpayld_vector  (0 to 16-1);
   ------Write response                  
   signal I_Bvalid    : std_logic_vector(0 to 16-1); 
   signal I_Bready    : std_logic_vector(0 to 16-1); 
   signal I_Bpayld    : tBpayld_vector  (0 to 16-1);

begin

   --Décodeur d'adresses
   
   segment_tmp <=      to_integer(unsigned(T_ARpayld.addr(31 downto 28))) when T_ARvalid='1' and T_AWvalid='0'
                  else to_integer(unsigned(T_AWpayld.addr(31 downto 28))) when T_ARvalid='0' and T_AWvalid='1'
                  else 0;
   
   process(clk)
   begin
      if rising_edge(clk)
         then    if (reset  ='1'                         ) then segment_reg <= 0;
              elsif (   (T_ARvalid='1' and T_ARready='1')
                     or (T_AWvalid='1' and T_AWready='1')) then segment_reg <= segment_tmp;
              end if;
      end if;
   end process;

   segment  <= segment_tmp when (   T_ARvalid='1'
                                 or T_AWvalid='1') else segment_reg;
   
   --Réunion des entrées
   I_ARready  <= I0_ARready & I1_ARready & I2_ARready & I3_ARready & I4_ARready & I5_ARready & I6_ARready & I7_ARready & I8_ARready & I9_ARready & I10_ARready & I11_ARready & I12_ARready & I13_ARready & I14_ARready & I15_ARready; 
   I_Rvalid   <= I0_Rvalid  & I1_Rvalid  & I2_Rvalid  & I3_Rvalid  & I4_Rvalid  & I5_Rvalid  & I6_Rvalid  & I7_Rvalid  & I8_Rvalid  & I9_Rvalid  & I10_Rvalid  & I11_Rvalid  & I12_Rvalid  & I13_Rvalid  & I14_Rvalid  & I15_Rvalid ; 
   I_Rpayld   <= I0_Rpayld  & I1_Rpayld  & I2_Rpayld  & I3_Rpayld  & I4_Rpayld  & I5_Rpayld  & I6_Rpayld  & I7_Rpayld  & I8_Rpayld  & I9_Rpayld  & I10_Rpayld  & I11_Rpayld  & I12_Rpayld  & I13_Rpayld  & I14_Rpayld  & I15_Rpayld ; 
   I_AWready  <= I0_AWready & I1_AWready & I2_AWready & I3_AWready & I4_AWready & I5_AWready & I6_AWready & I7_AWready & I8_AWready & I9_AWready & I10_AWready & I11_AWready & I12_AWready & I13_AWready & I14_AWready & I15_AWready; 
   I_Wready   <= I0_Wready  & I1_Wready  & I2_Wready  & I3_Wready  & I4_Wready  & I5_Wready  & I6_Wready  & I7_Wready  & I8_Wready  & I9_Wready  & I10_Wready  & I11_Wready  & I12_Wready  & I13_Wready  & I14_Wready  & I15_Wready ; 
   I_Bvalid   <= I0_Bvalid  & I1_Bvalid  & I2_Bvalid  & I3_Bvalid  & I4_Bvalid  & I5_Bvalid  & I6_Bvalid  & I7_Bvalid  & I8_Bvalid  & I9_Bvalid  & I10_Bvalid  & I11_Bvalid  & I12_Bvalid  & I13_Bvalid  & I14_Bvalid  & I15_Bvalid ; 
   I_Bpayld   <= I0_Bpayld  & I1_Bpayld  & I2_Bpayld  & I3_Bpayld  & I4_Bpayld  & I5_Bpayld  & I6_Bpayld  & I7_Bpayld  & I8_Bpayld  & I9_Bpayld  & I10_Bpayld  & I11_Bpayld  & I12_Bpayld  & I13_Bpayld  & I14_Bpayld  & I15_Bpayld ; 

   --AR : Read command   
   process(T_ARvalid,segment,I_ARready,T_ARpayld)
   begin
      I_ARvalid <= (others=>'0');
      T_ARready <= '0';
      I_ARpayld <= (others=>dummyARpayld);
      if (T_ARvalid='1')
         then I_ARvalid(segment) <= '1';
              T_ARready          <= I_ARready(segment);
              I_ARpayld(segment) <= T_ARpayld;
      end if;
   end process;
   
   --Read data
   process(I_Rvalid,segment,T_Rready,I_Rpayld)
   begin
      T_Rvalid <= '0';
      I_Rready <= (others=>'0');
      T_Rpayld <= dummyRpayld;
      if (I_Rvalid(segment)='1')
         then T_Rvalid          <= '1';
              I_Rready(segment) <= T_Rready;
              T_Rpayld          <= I_Rpayld(segment);
      end if;
   end process;

   --Write command
   process(T_AWvalid,segment,I_AWready,T_AWpayld)
   begin
      I_AWvalid <= (others=>'0');
      T_AWready <= '0';
      I_AWpayld <= (others=>dummyAWpayld);
      if (T_AWvalid='1')
         then I_AWvalid(segment) <= '1';
              T_AWready          <= I_AWready(segment);
              I_AWpayld(segment) <= T_AWpayld;
      end if;
   end process;

   --Write data
   process(T_Wvalid,segment,I_Wready,T_Wpayld)
   begin
      I_Wvalid <= (others=>'0');
      T_Wready <= '0';
      I_Wpayld <= (others=>dummyWpayld);
      if (T_Wvalid='1')
         then I_Wvalid(segment) <= '1';
              T_Wready          <= I_Wready(segment);
              I_Wpayld(segment) <= T_Wpayld;
      end if;
   end process;
   
   ----Write response
   process(I_Bvalid,segment,T_Bready,I_Bpayld)
   begin
      T_Bvalid <= '0';
      I_Bready <= (others=>'0');
      T_Bpayld <= dummyBpayld;
      if (I_Bvalid(segment)='1')
         then T_Bvalid          <= '1';
              I_Bready(segment) <= T_Bready;
              T_Bpayld          <= I_Bpayld(segment);
      end if;
   end process;

   --Séparation des sorties
   I0_ARvalid <= I_ARvalid(0); I1_ARvalid <= I_ARvalid(1); I2_ARvalid <= I_ARvalid(2); I3_ARvalid <= I_ARvalid(3); I4_ARvalid <= I_ARvalid(4); I5_ARvalid <= I_ARvalid(5); I6_ARvalid <= I_ARvalid(6); I7_ARvalid <= I_ARvalid(7); I8_ARvalid <= I_ARvalid(8); I9_ARvalid <= I_ARvalid(9); I10_ARvalid <= I_ARvalid(10); I11_ARvalid <= I_ARvalid(11); I12_ARvalid <= I_ARvalid(12); I13_ARvalid <= I_ARvalid(13); I14_ARvalid <= I_ARvalid(14); I15_ARvalid <= I_ARvalid(15);
   I0_ARpayld <= I_ARpayld(0); I1_ARpayld <= I_ARpayld(1); I2_ARpayld <= I_ARpayld(2); I3_ARpayld <= I_ARpayld(3); I4_ARpayld <= I_ARpayld(4); I5_ARpayld <= I_ARpayld(5); I6_ARpayld <= I_ARpayld(6); I7_ARpayld <= I_ARpayld(7); I8_ARpayld <= I_ARpayld(8); I9_ARpayld <= I_ARpayld(9); I10_ARpayld <= I_ARpayld(10); I11_ARpayld <= I_ARpayld(11); I12_ARpayld <= I_ARpayld(12); I13_ARpayld <= I_ARpayld(13); I14_ARpayld <= I_ARpayld(14); I15_ARpayld <= I_ARpayld(15);
   I0_Rready  <= I_Rready (0); I1_Rready  <= I_Rready (1); I2_Rready  <= I_Rready (2); I3_Rready  <= I_Rready (3); I4_Rready  <= I_Rready (4); I5_Rready  <= I_Rready (5); I6_Rready  <= I_Rready (6); I7_Rready  <= I_Rready (7); I8_Rready  <= I_Rready (8); I9_Rready  <= I_Rready (9); I10_Rready  <= I_Rready (10); I11_Rready  <= I_Rready (11); I12_Rready  <= I_Rready (12); I13_Rready  <= I_Rready (13); I14_Rready  <= I_Rready (14); I15_Rready  <= I_Rready (15);
   I0_AWvalid <= I_AWvalid(0); I1_AWvalid <= I_AWvalid(1); I2_AWvalid <= I_AWvalid(2); I3_AWvalid <= I_AWvalid(3); I4_AWvalid <= I_AWvalid(4); I5_AWvalid <= I_AWvalid(5); I6_AWvalid <= I_AWvalid(6); I7_AWvalid <= I_AWvalid(7); I8_AWvalid <= I_AWvalid(8); I9_AWvalid <= I_AWvalid(9); I10_AWvalid <= I_AWvalid(10); I11_AWvalid <= I_AWvalid(11); I12_AWvalid <= I_AWvalid(12); I13_AWvalid <= I_AWvalid(13); I14_AWvalid <= I_AWvalid(14); I15_AWvalid <= I_AWvalid(15);
   I0_AWpayld <= I_AWpayld(0); I1_AWpayld <= I_AWpayld(1); I2_AWpayld <= I_AWpayld(2); I3_AWpayld <= I_AWpayld(3); I4_AWpayld <= I_AWpayld(4); I5_AWpayld <= I_AWpayld(5); I6_AWpayld <= I_AWpayld(6); I7_AWpayld <= I_AWpayld(7); I8_AWpayld <= I_AWpayld(8); I9_AWpayld <= I_AWpayld(9); I10_AWpayld <= I_AWpayld(10); I11_AWpayld <= I_AWpayld(11); I12_AWpayld <= I_AWpayld(12); I13_AWpayld <= I_AWpayld(13); I14_AWpayld <= I_AWpayld(14); I15_AWpayld <= I_AWpayld(15);
   I0_Wvalid  <= I_Wvalid (0); I1_Wvalid  <= I_Wvalid (1); I2_Wvalid  <= I_Wvalid (2); I3_Wvalid  <= I_Wvalid (3); I4_Wvalid  <= I_Wvalid (4); I5_Wvalid  <= I_Wvalid (5); I6_Wvalid  <= I_Wvalid (6); I7_Wvalid  <= I_Wvalid (7); I8_Wvalid  <= I_Wvalid (8); I9_Wvalid  <= I_Wvalid (9); I10_Wvalid  <= I_Wvalid (10); I11_Wvalid  <= I_Wvalid (11); I12_Wvalid  <= I_Wvalid (12); I13_Wvalid  <= I_Wvalid (13); I14_Wvalid  <= I_Wvalid (14); I15_Wvalid  <= I_Wvalid (15);
   I0_Wpayld  <= I_Wpayld (0); I1_Wpayld  <= I_Wpayld (1); I2_Wpayld  <= I_Wpayld (2); I3_Wpayld  <= I_Wpayld (3); I4_Wpayld  <= I_Wpayld (4); I5_Wpayld  <= I_Wpayld (5); I6_Wpayld  <= I_Wpayld (6); I7_Wpayld  <= I_Wpayld (7); I8_Wpayld  <= I_Wpayld (8); I9_Wpayld  <= I_Wpayld (9); I10_Wpayld  <= I_Wpayld (10); I11_Wpayld  <= I_Wpayld (11); I12_Wpayld  <= I_Wpayld (12); I13_Wpayld  <= I_Wpayld (13); I14_Wpayld  <= I_Wpayld (14); I15_Wpayld  <= I_Wpayld (15);
   I0_Bready  <= I_Bready (0); I1_Bready  <= I_Bready (1); I2_Bready  <= I_Bready (2); I3_Bready  <= I_Bready (3); I4_Bready  <= I_Bready (4); I5_Bready  <= I_Bready (5); I6_Bready  <= I_Bready (6); I7_Bready  <= I_Bready (7); I8_Bready  <= I_Bready (8); I9_Bready  <= I_Bready (9); I10_Bready  <= I_Bready (10); I11_Bready  <= I_Bready (11); I12_Bready  <= I_Bready (12); I13_Bready  <= I_Bready (13); I14_Bready  <= I_Bready (14); I15_Bready  <= I_Bready (15);   
      
end a;
