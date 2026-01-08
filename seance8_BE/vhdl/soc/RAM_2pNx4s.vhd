library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

/*library xpm;
use xpm.vcomponents.all;*/

entity RAM_2pNx4s is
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
end entity;

architecture a of RAM_2pNx4s is
    
   type ttab is array (0 to 2**N-1) of std_logic_vector(32-1 downto 0);
    
   signal tab : ttab;
   
begin   
   
   process(clk)
   begin
      if (clk'event and clk='1')
         then if (RnW='0')
                 then if (BE(0)='1') then tab(to_integer(unsigned(address(N+2-1 downto 2))))( 7 downto  0) <= data_in( 7 downto  0); end if;
                      if (BE(1)='1') then tab(to_integer(unsigned(address(N+2-1 downto 2))))(15 downto  8) <= data_in(15 downto  8); end if;
                      if (BE(2)='1') then tab(to_integer(unsigned(address(N+2-1 downto 2))))(23 downto 16) <= data_in(23 downto 16); end if;
                      if (BE(3)='1') then tab(to_integer(unsigned(address(N+2-1 downto 2))))(31 downto 24) <= data_in(31 downto 24); end if;
              end if;
      end if;
   end process;
   
   process(clk)
   begin
      if (clk'event and clk='1') 
         then if (reset='1')
                 then data_out <= (others=>'0');
                 else data_out <= tab(to_integer(unsigned(address(N+2-1 downto 2))));
              end if;
      end if;
   end process;

end a;

/*architecture b of RAM_2pNx4s is

   constant memfile : string := "none";
   
   signal bram_rst_a    : std_logic;
   signal bram_clk_a    : std_logic;
   signal bram_en_a     : std_logic;
   signal bram_we_a     : std_logic_vector( 4-1   downto 0  );
   signal bram_addr_a   : std_logic_vector( N-1+2 downto 0+2);
   signal bram_wrdata_a : std_logic_vector(32-1   downto 0  );
   signal bram_rddata_a : std_logic_vector(32-1   downto 0  );

begin
 
   bram_rst_a    <= reset;
   bram_clk_a    <= clk;
   bram_en_a     <= '1';
   bram_we_a     <= BE when RnW='0' else (others=>'0');
   bram_addr_a   <= address(N-1+2 downto 0+2);
   bram_wrdata_a <= data_in;
   data_out      <= bram_rddata_a;
  
   U0 : xpm_memory_spram
   generic map (
      ADDR_WIDTH_A        => N,              
      AUTO_SLEEP_TIME     => 0,           
      BYTE_WRITE_WIDTH_A  => 8,       
      CASCADE_HEIGHT      => 0,            
      ECC_MODE            => "no_ecc",           
      MEMORY_INIT_FILE    => memfile,     
      MEMORY_INIT_PARAM   => "",       
      MEMORY_OPTIMIZATION => "true",  
      MEMORY_PRIMITIVE    => "block",     
      MEMORY_SIZE         => 2**(N)*32,            
      MESSAGE_CONTROL     => 0,           
      READ_DATA_WIDTH_A   => 32,        
      READ_LATENCY_A      => 1,            
      READ_RESET_VALUE_A  => "00000000",      
      RST_MODE_A          => "SYNC",           
      SIM_ASSERT_CHK      => 1, 
      USE_MEM_INIT        => 1,              
      WAKEUP_TIME         => "disable_sleep", 
      WRITE_DATA_WIDTH_A  => 32,       
      WRITE_MODE_A        => "read_first"    
   )
   port map (
      dbiterra       => open,       
      douta          => bram_rddata_a,         
      sbiterra       => open,       
      addra          => bram_addr_a,         
      clka           => bram_clk_a,           
      dina           => bram_wrdata_a,           
      ena            => bram_en_a,             
      injectdbiterra => '0',  
      injectsbiterra => '0',     
      regcea         => '1',          
      rsta           => bram_rst_a,           
      sleep          => '0',           
      wea            => bram_we_a              
   );

end b;*/