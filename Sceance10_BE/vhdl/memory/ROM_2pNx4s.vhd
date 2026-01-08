library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;

library xpm;
use xpm.vcomponents.all;

entity ROM_2pNx4s is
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
end entity;

architecture a of ROM_2pNx4s is
    
   type ttab is array (0 to 2**N-1) of std_logic_vector(32-1 downto 0);

   -- impure function InitMemFromFile (MemFileName : in string) return ttab is
      -- file text_file : text open read_mode is MemFileName;
      -- variable text_line : line;
      -- variable mem_content : ttab;
   -- begin
      -- readline(text_file, text_line);           --Skip the first line
      -- for i in ttab'range loop                  --Load data from file to memory, line by line
         -- if(not endfile(text_file))then
             -- readline(text_file, text_line);
             -- hread(text_line, mem_content(i));
         -- end if;
      -- end loop;
     -- return mem_content;
   -- end function;

   impure function InitMemFromFile (MemFileName : in string) return ttab is
      file text_file : text open read_mode is MemFileName;
      variable text_line : line;
      variable mem_content : ttab;
      variable i : integer := 0;
   begin
      readline(text_file, text_line);           --Skip the first line
      text_line := new string'("");
      while (not endfile(text_file)) loop
          readline(text_file, text_line);
          while (text_line'length>0 and i <2**N) loop
              hread(text_line, mem_content(i));
              i := i+1;
          end loop;
      end loop;
      return mem_content;
   end function;


   signal tab : ttab := InitMemFromFile(FILE_NAME);

begin   
    
   process(clk)
   begin
      if (clk'event and clk='1') 
         then if (reset='1')
                 then data <= (others=>'0');
                 else data <= tab(to_integer(unsigned(address(N+2-1 downto 2))));
              end if;
      end if;
   end process;
   
end a;

architecture b of ROM_2pNx4s is

   constant memfile       : string := FILE_NAME;
   signal   brom_rst_a    : std_logic;
   signal   brom_clk_a    : std_logic;
   signal   brom_en_a     : std_logic;
   signal   brom_addr_a   : std_logic_vector( N-1+2 downto 0+2);
   signal   brom_rddata_a : std_logic_vector(32-1   downto 0  );

begin

   brom_rst_a    <= reset;
   brom_clk_a    <= clk;
   brom_en_a     <= '1';
   brom_addr_a   <= address(N-1+2 downto 0+2);
   data          <= brom_rddata_a;
   
   U0 : xpm_memory_sprom
   generic map (
      ADDR_WIDTH_A        => N,              
      AUTO_SLEEP_TIME     => 0,           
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
      WAKEUP_TIME         => "disable_sleep"  
   )
   port map (
      dbiterra       => open,
      douta          => brom_rddata_a, 
      sbiterra       => open,
      addra          => brom_addr_a,
      clka           => brom_clk_a,           
      ena            => brom_en_a,            
      injectdbiterra => '0', 
      injectsbiterra => '0', 
      regcea         => '1',                 
      rsta           => brom_rst_a,                     
      sleep          => '0'                    
   );

end b;