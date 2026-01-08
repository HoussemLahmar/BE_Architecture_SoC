library ieee;
use ieee.std_logic_1164.all;

package pack_axi_types is
                        
   type tARpayld is record
      addr : std_logic_vector(32-1 downto 2); 
   end record;

   type tRpayld is record
      data : std_logic_vector(32-1 downto 0); 
      resp : std_logic_vector( 2-1 downto 0); 
   end record;

   type tAWpayld is record
      addr : std_logic_vector(32-1 downto 2); 
   end record;

   type tWpayld is record
      BE   : std_logic_vector( 4-1 downto 0);
      data : std_logic_vector(32-1 downto 0); 
   end record;

   type tBpayld is record
      resp : std_logic_vector( 2-1 downto 0); 
   end record;
   
   type tARpayld_vector is array (natural range <>) of tARpayld;
   
   type tRpayld_vector  is array (natural range <>) of tRpayld;

   type tAWpayld_vector is array (natural range <>) of tAWpayld;
   
   type tWpayld_vector  is array (natural range <>) of tWpayld;
   
   type tBpayld_vector  is array (natural range <>) of tBpayld;

   
   constant dummyARpayld : tARpayld := (
      addr => (others => '-')
   );

   constant dummyRpayld  : tRpayld  := (
      data => (others => '-'),
      resp => (others => '-')
   );

   constant dummyAWpayld : tAWpayld := (
      addr => (others => '-')
   );

   constant dummyWpayld  : tWpayld  := (
      BE   => (others => '-'),
      data => (others => '-')
   );

   constant dummyBpayld  : tBpayld  := (
      resp => (others => '-')
   );

end package;

