library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library soc;
use soc.pack_soc_components.all;

entity tb_system is
   generic(
      PC_START_ADDRESS    : std_logic_vector(32-1 downto 0) := x"0000_0000";
      SIMULATION          : boolean                         := true;
      TRACE               : boolean                         := true;
      PROGRAM_FILE_NAME   : string                          := "../asm/prog_c_0/I0.mem";
      CONSTANTS_FILE_NAME : string                          := "../asm/prog_c_0/D1.mem"
   );
end entity;

architecture a of tb_system is
 
   signal reset     : std_logic;
   signal clk       : std_logic := '1';
   signal enable    : std_logic;
   signal RX        : std_logic;
   signal TX        : std_logic;
   signal data_in   : std_logic_vector(32-1 downto 0);
   signal data_out  : std_logic_vector(32-1 downto 0);
   signal video_in  : std_logic_vector(32-1 downto 0);
   signal video_out : std_logic_vector(32-1 downto 0);

begin

   DUT : system
   generic map(
      PC_START_ADDRESS    => PC_START_ADDRESS,
      SIMULATION          => SIMULATION,
      TRACE               => TRACE,
      PROGRAM_FILE_NAME   => PROGRAM_FILE_NAME,
      CONSTANTS_FILE_NAME => CONSTANTS_FILE_NAME
   )
   port map(
      reset     => reset,
      clk       => clk,
      enable    => enable,
      RX        => RX,
      TX        => TX,
      data_in   => data_in,  
      data_out  => data_out, 
      video_in  => video_in, 
      video_out => video_out
   );
   
   reset <= '1', '0' after 110 ns;
   
   clk <= not clk after 50 ns;
   
   enable <= '1';
   
   data_in <= (others=>'U');
   
   video_in <= (others=>'U');
   
end a;
