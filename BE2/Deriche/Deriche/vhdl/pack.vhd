library ieee;
use ieee.std_logic_1164.all;

package pack is
    
   component cellule1
      generic (
         N : integer
      );
      port (
         reset      : in  std_logic;
         clk        : in  std_logic;
         enable_in  : in  std_logic;
         gamma      : in  std_logic_vector(  2 downto 0);
         X          : in  std_logic_vector(N-1 downto 0);
         Y          : out std_logic_vector(N-1 downto 0);
         enable_out : out std_logic        
      );
   end component;

   component cellule2
      generic (
          N : integer
      );
      port (
        reset      : in  std_logic;
        clk        : in  std_logic;
        enable_in  : in  std_logic;
        gamma      : in  std_logic_vector(  2 downto 0);
        X          : in  std_logic_vector(N-1 downto 0);
        Y          : out std_logic_vector(N-1 downto 0);
        enable_out : out std_logic        
      );
   end component;
   
end package;
