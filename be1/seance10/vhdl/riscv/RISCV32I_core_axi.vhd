library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library RISCV;
use RISCV.pack_RISCV32I_types.all;
use RISCV.pack_RISCV32I_components.all;

library soc;
use soc.pack_axi_types.all;

entity RISCV32I_core_axi is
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
end entity;

architecture a of RISCV32I_core_axi is

   type state is (S0,S1,S2,S3R,S4R,S3W,S4W,S5W);

   signal pstate : state;
   signal fstate : state;
                         
   signal IAddr     : std_logic_vector(32-1 downto 2); 
   signal IR        : std_logic_vector(32-1 downto 0); 
   signal IR_reg    : std_logic_vector(32-1 downto 0); 
   signal DBE       : std_logic_vector( 4-1 downto 0); 
   signal DADDR     : std_logic_vector(32-1 downto 2); 
   signal DRead     : std_logic; 
   signal DWrite    : std_logic; 
   signal DData_out : std_logic_vector(32-1 downto 0); 
   signal DData_in  : std_logic_vector(32-1 downto 0);
   
   signal enable_PC : std_logic; 
   signal enable_RB : std_logic; 

   signal DReadBusError  : std_logic; 
   signal DWriteBusError : std_logic; 

begin

   U0 : RISCV32I_core
   generic map(
      PC_START_ADDRESS => PC_START_ADDRESS,
      TRACE            => TRACE
   )
   port map(
      --Controls
      reset       => reset,
      clk         => clk, 
      enable_PC   => enable_PC,
      enable_RB   => enable_RB,
      --Instructions Bus 
      IAddr       => IAddr, 
      IData       => IR, 
      --Data Bus
      DBE         => DBE,
      DAddr       => DAddr, 
      DRead       => DRead,
      DWrite      => DWrite,
      DData_out   => DData_out,
      DData_in    => DData_in
   );

   --Neutralisation des écritures sur le bus d'instruction
   iAWvalid <= '0'; iAWpayld <= dummyAWpayld;
   iWvalid  <= '0'; iWpayld  <= dummyWpayld;
   iBready  <= '1'; 

   --iARpayld : Adresse d'instruction
   iARpayld.addr <= IAddr when iARvalid='1' else (others=>'-');

   --iRpayld : Registre d'instruction
   process(clk)
   begin
      if rising_edge(clk)
         then    if (reset  ='1'                ) then IR_reg <= x"00000013"; --NOP (addi x0,x0,0)
              elsif (iRvalid='1' and iRready='1') then IR_reg <= iRpayld.data;
              end if;
      end if;
   end process;

   IR <= iRpayld.data when iRvalid='1' and iRready='1' else IR_reg;

   --dARpayld : Adresse de lecture
   dARpayld.addr <= DAddr when dARvalid='1' else (others=>'-');

   --dRpayld : Donnée en lecture
   DData_in      <= dRpayld.data when dRvalid='1'                        else (others=>'-');
   DReadBusError <= '1'          when dRvalid='1' and dRpayld.resp/="00" else '0';
   
   --dAWpayld : Adresse d'écriture
   dAWpayld.addr <= DAddr when dAWvalid='1' else (others=>'-');

   --dWpayld : Donnée en écriture
   dWpayld.data <= DData_out when dWvalid='1' else (others=>'-');
   dWpayld.BE   <= DBE       when dWvalid='1' else (others=>'-');

   --dBpayld : Réponse en écriture
   DWriteBusError <= '1' when dBvalid='1' and  dBpayld.resp/="00" else '0';

   --Registres d'état
   process(clk)
   begin
      if rising_edge(clk)
         then    if (reset  ='1') then pstate <= S0    ;
              elsif (enable ='1') then pstate <= fstate;
                                  else pstate <= pstate;
              end if;
      end if;
   end process;
   
   --FSM
   process(pstate,iARready,iRvalid,DRead,DWrite,dARready,dRvalid,dAWready,dWready,dBvalid)
   begin
      --Sorties par défaut
      enable_PC <= '0';
      enable_RB <= '0';
      iARvalid  <= '0';
      iRready   <= '0';
      dARvalid  <= '0';
      dRready   <= '0';
      dAWvalid  <= '0';
      dWvalid   <= '0';
      dBready   <= '0';
      
      --Mise à jour des sorties
      case pstate is

         when S0  => --Initialisation
                     fstate <= S1;

         when S1  => --Demande d'une instruction
                     iARvalid <= '1';
                     if (iARready='1')
                        then --Demande acceptée
                             fstate <= S2;
                        else --Attente  
                             fstate <= S1;
                     end if;  
                  
         when S2  => --Attente de l'instruction
                     iRready <= '1';
                        if (iRvalid='1' and DRead='0' and DWrite='0')
                           then --Instruction reçue autre que LOAD ou SAVE => instruction terminée
                                fstate    <= S1;
                                enable_PC <= '1';
                                enable_RB <= '1';
                     elsif (iRvalid='1' and DRead='1' and DWrite='0')
                           then --Instruction reçue LOAD 
                                fstate   <= S3R;
                     elsif (iRvalid='1' and DRead='0' and DWrite='1')
                           then --Instruction reçue STORE 
                                fstate   <= S3W;
                     else  --Attente 
                           fstate <= S2;
                     end if;  

         when S3R => --Demande de lecture
                    dARvalid <= '1';
                    if (dARready='1')
                       then --Demande acceptée   
                            fstate <= S4R;
                       else --Attente 
                            fstate <= S3R;
                    end if;  

         when S4R => --Attente de la donnée
                     dRready <= '1';
                     if (dRvalid='1')
                        then --Donnée reçue => instruction terminée
                             fstate    <= S1;
                             enable_PC <= '1';
                             enable_RB <= '1';
                        else --Attente 
                             fstate <= S4R;
                     end if; 

         when S3W => --Demande d'écriture
                     dAWvalid <= '1';
                     if (dAWready='1')
                        then --Demande acceptée   
                             fstate <= S4W;
                        else --Attente 
                             fstate <= S3W;
                     end if;  

         when S4W => --Envoi de la donnée à écrire
                     dWvalid <= '1';
                     if (dWready='1')
                        then --Donnée envoyée   
                             fstate <= S5W;
                        else --Attente 
                             fstate <= S4W;
                     end if;  

         when S5W => --Attente de la réponse
                     dBready <= '1';
                     if (dBvalid='1')
                        then --Réponse reçue => fin de l'instruction 
                             fstate    <= S1;
                             enable_PC <= '1';
                             enable_RB <= '1';
                        else --Attente 
                             fstate <= S5W;
                     end if;  

      end case;
   end process;

end a;