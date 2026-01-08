library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
library RISCV;
use RISCV.pack_RISCV32I_types.all;
use RISCV.pack_RISCV32I_components.all;

entity RISCV32I_core is
   generic(
      PC_START_ADDRESS : std_logic_vector(32-1 downto 0) := x"00000000"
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
end entity RISCV32I_core;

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
   --Instruction interface
   IAddr <= PC(31 downto 2);
   inst  <= IData;
   
   --Data interface
   DBE       <= BE;
   DAddr     <= addr(31 downto 2);
   DRead     <= data_read;
   DWrite    <= data_write;
   DData_out <= data_out;
   data_in   <= DData_in;
   
   --Controller (U0)
   U0: controller
   port map(
      inst           => inst,
      C              => C,
      decoded_inst   => decoded_inst,
      reg_write      => reg_write,
      PCrs1d_select  => PCrs1d_select,
      imm4BJI_select => imm4BJI_select,
      A_select       => A_select,
      B_select       => B_select,
      op             => op,
      data_write     => data_write,
      data_read      => data_read,
      rdd_select     => rdd_select
   );
   
   --PC (U1) - Program Counter register
   process(clk, reset)
   begin
      if reset = '1' then
         PC <= PC_START_ADDRESS;
      elsif rising_edge(clk) then
         if enable_PC = '1' then
            PC <= NPC;
         end if;
      end if;
   end process;
   
   --Decoder (U2)
   U2: decoder
   port map(
      inst => inst,
      rs1a => rs1a,
      rs2a => rs2a,
      rda  => rda,
      immI => immI,
      immS => immS,
      immB => immB,
      immU => immU,
      immJ => immJ
   );
   
   --Register bank (U3)
   U3: RegBank
   port map(
      reset        => reset,
      clk          => clk,
      enable       => enable_RB,
      address_out1 => rs1a,
      data_out1    => rs1d,
      address_out2 => rs2a,
      data_out2    => rs2d,
      wr           => reg_write,
      address_in   => rda,
      data_in      => rdd
   );
   
   --Multiplexor PCrs1d_select (MUX 2:1)
   process(PCrs1d_select, PC, rs1d)
   begin
      if PCrs1d_select = 0 then
         PCrs1d <= PC;
      else
         PCrs1d <= rs1d;
      end if;
   end process;
   
   --Multiplexor imm4BJI_select (MUX 4:1)
   process(imm4BJI_select, immB, immJ, immI)
   begin
      case imm4BJI_select is
         when 0 =>
            imm4BJI <= x"00000004";
         when 1 =>
            imm4BJI <= immB;
         when 2 =>
            imm4BJI <= immJ;
         when 3 =>
            imm4BJI <= immI;
         when others =>
            imm4BJI <= x"00000000";
      end case;
   end process;
   
   --Multiplexor A_select (MUX 2:1)
   process(A_select, rs1d, PC)
   begin
      if A_select = 0 then
         A <= rs1d;
      else
         A <= PC;
      end if;
   end process;
   
   --Multiplexor B_select (MUX 5:1)
   process(B_select, rs2d, immI, immS, immU, PC)
   begin
      case B_select is
         when 0 =>
            B <= rs2d;
         when 1 =>
            B <= immI;
         when 2 =>
            B <= immS;
         when 3 =>
            B <= immU;
         when 4 =>
            B <= PC;
         when others =>
            B <= x"00000000";
      end case;
   end process;
   
   --Arithmetic and logic unit (U4)
   U4: ALU
   port map(
      op => op,
      a  => A,
      b  => B,
      c  => C
   );
   
   --Address calculation (adder for NPC)
   addr <= std_logic_vector(unsigned(PCrs1d) + unsigned(imm4BJI));
   NPC  <= addr;
   
   --BE generation (U5)
   U5: BE_generator
   port map(
      inst    => inst,
      address => addr(1 downto 0),
      BE      => BE
   );
   
   --Output data formatting (U6)
   U6: output_data_manager
   port map(
      inst     => inst,
      data_in  => rs2d,
      data_out => data_out
   );
   
   --Input data formatting
   input_data_mgr: input_data_manager
   port map(
      inst     => inst,
      BE       => BE,
      data_in  => data_in,
      data_out => data_in1
   );
   
   --Result multiplexor (rdd_select)
   process(rdd_select, C, data_in1)
   begin
      if rdd_select = 0 then
         result <= C;
      else
         result <= data_in1;
      end if;
   end process;
   
   rdd <= result;
   
end architecture a;
