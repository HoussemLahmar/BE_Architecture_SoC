library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use std.textio.all;
use ieee.std_logic_textio.all;

library soc;
use soc.pack_axi_types.all;

library gpio;
use gpio.pack_gpio_components.all;

entity gpio_axi is
   generic(
      SIMULATION : boolean := false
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
      Bpayld   : out tBpayld;
      --External interface
      data_in  : in  std_logic_vector(32-1 downto 0);
      data_out : out std_logic_vector(32-1 downto 0)
   );
end entity;

architecture a of gpio_axi is

   type stateR is (S0,S1,S2);
   signal pstateR : stateR;
   signal fstateR : stateR;

   type stateW is (S0,S1,S2,S3);
   signal pstateW : stateW;
   signal fstateW : stateW;

   -- Registres GPIO
   signal gpio_data_reg    : std_logic_vector(31 downto 0); -- Data register
   signal gpio_dir_reg     : std_logic_vector(31 downto 0); -- Direction register (1=output, 0=input)
   signal gpio_set_reg     : std_logic_vector(31 downto 0); -- Set register (set bits to 1)
   signal gpio_clear_reg   : std_logic_vector(31 downto 0); -- Clear register (clear bits to 0)
   signal gpio_int_en_reg  : std_logic_vector(31 downto 0); -- Interrupt enable register
   signal gpio_int_status  : std_logic_vector(31 downto 0); -- Interrupt status register
   
   -- Signaux internes
   signal read_data        : std_logic_vector(31 downto 0);
   signal read_address     : std_logic_vector(31 downto 0);
   signal write_address    : std_logic_vector(31 downto 0);
   signal write_data       : std_logic_vector(31 downto 0);
   
   -- Constantes d'adressage
   constant GPIO_DATA_ADDR     : std_logic_vector(31 downto 0) := x"00000000";
   constant GPIO_DIR_ADDR      : std_logic_vector(31 downto 0) := x"00000004";
   constant GPIO_SET_ADDR      : std_logic_vector(31 downto 0) := x"00000008";
   constant GPIO_CLEAR_ADDR    : std_logic_vector(31 downto 0) := x"0000000C";
   constant GPIO_INT_EN_ADDR   : std_logic_vector(31 downto 0) := x"00000010";
   constant GPIO_INT_STAT_ADDR : std_logic_vector(31 downto 0) := x"00000014";

begin

-- Réception - Lecture
   -- FSM lecture
   process(clk)
   begin
      if rising_edge(clk) then
         if (reset = '1') then 
            pstateR <= S0;
         elsif (enable = '1') then 
            pstateR <= fstateR;
         else 
            pstateR <= pstateR;
         end if;
      end if;
   end process;
   
   process(pstateR, ARvalid, Rready)
   begin
      -- Sorties par défaut
      ARready <= '0';
      Rvalid  <= '0';
      
      -- Mise à jour des sorties par défaut
      case pstateR is
         when S0 => -- Initialisation
                    fstateR <= S1;

         when S1 => -- Attente d'une demande de lecture
                    ARready <= '1';
                    if (ARvalid = '1') then
                       -- Demande prise en compte
                       fstateR <= S2;
                    else
                       -- Attente  
                       fstateR <= S1;
                    end if;  

         when S2 => -- Attente de transfert de la donnée
                    Rvalid <= '1';
                    if (Rready = '1') then
                       -- Transfert terminé   
                       fstateR <= S1;
                    else
                       -- Attente 
                       fstateR <= S2;
                    end if;  
      end case;
   end process;
   
   -- Traitement des lectures GPIO
   process(clk)
   begin
      if rising_edge(clk) then
         if reset = '1' then
            read_data <= (others => '0');
            Rpayld.rdata <= (others => '0');
            Rpayld.rresp <= (others => '0');
            Rpayld.rlast <= '1';
            Rpayld.id <= (others => '0');
         elsif enable = '1' then
            -- Capture de l'adresse de lecture
            if pstateR = S1 and ARvalid = '1' and ARready = '1' then
               read_address <= ARpayld.addr;
               Rpayld.id <= ARpayld.id;
               
               -- Sélection du registre à lire selon l'adresse
               case ARpayld.addr(7 downto 0) is
                  when GPIO_DATA_ADDR(7 downto 0) =>
                     -- Lecture des données GPIO (entrées pour les bits en input, sorties pour les bits en output)
                     for i in 0 to 31 loop
                        if gpio_dir_reg(i) = '1' then
                           read_data(i) <= gpio_data_reg(i); -- Lecture de la valeur de sortie
                        else
                           read_data(i) <= data_in(i);       -- Lecture de l'entrée externe
                        end if;
                     end loop;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when GPIO_DIR_ADDR(7 downto 0) =>
                     read_data <= gpio_dir_reg;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when GPIO_SET_ADDR(7 downto 0) =>
                     read_data <= gpio_set_reg;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when GPIO_CLEAR_ADDR(7 downto 0) =>
                     read_data <= gpio_clear_reg;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when GPIO_INT_EN_ADDR(7 downto 0) =>
                     read_data <= gpio_int_en_reg;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when GPIO_INT_STAT_ADDR(7 downto 0) =>
                     read_data <= gpio_int_status;
                     Rpayld.rresp <= "00"; -- OKAY
                     
                  when others =>
                     read_data <= (others => '0');
                     Rpayld.rresp <= "11"; -- DECERR (adresse non supportée)
               end case;
            end if;
            
            -- Mise à jour de la sortie de lecture
            if pstateR = S2 then
               Rpayld.rdata <= read_data;
            end if;
         end if;
      end if;
   end process;

-- Transmission - Écriture
   -- FSM écriture
   process(clk)
   begin
      if rising_edge(clk) then
         if (reset = '1') then 
            pstateW <= S0;
         elsif (enable = '1') then 
            pstateW <= fstateW;
         else 
            pstateW <= pstateW;
         end if;
      end if;
   end process;

   process(pstateW, AWvalid, Wvalid, Bready)
   begin
      -- Sorties par défaut
      AWready <= '0';
      Wready  <= '0';
      Bvalid  <= '0';
      
      -- Mise à jour des sorties par défaut
      case pstateW is
         when S0 => -- Initialisation
                    fstateW <= S1;

         when S1 => -- Attente d'une demande d'écriture
                    AWready <= '1';
                    if (AWvalid = '1') then
                       -- Demande prise en compte
                       fstateW <= S2;
                    else
                       -- Attente  
                       fstateW <= S1;
                    end if;  

         when S2 => -- Attente de transfert de la donnée
                    Wready <= '1';
                    if (Wvalid = '1') then
                       -- Transfert terminé   
                       fstateW <= S3;
                    else
                       -- Attente 
                       fstateW <= S2;
                    end if;  

         when S3 => -- Attente de transfert de la réponse
                    Bvalid <= '1';
                    if (Bready = '1') then
                       -- Transfert terminé   
                       fstateW <= S1;
                    else
                       -- Attente 
                       fstateW <= S3;
                    end if;  
      end case;
   end process;

   -- Traitement des écritures GPIO et gestion des sorties
   process(clk)
   begin
      if rising_edge(clk) then
         if reset = '1' then
            gpio_data_reg <= (others => '0');
            gpio_dir_reg <= (others => '0');
            gpio_set_reg <= (others => '0');
            gpio_clear_reg <= (others => '0');
            gpio_int_en_reg <= (others => '0');
            gpio_int_status <= (others => '0');
            data_out <= (others => '0');
            Bpayld.bresp <= (others => '0');
            Bpayld.id <= (others => '0');
            write_address <= (others => '0');
            write_data <= (others => '0');
         elsif enable = '1' then
            -- Capture de l'adresse d'écriture
            if pstateW = S1 and AWvalid = '1' and AWready = '1' then
               write_address <= AWpayld.addr;
               Bpayld.id <= AWpayld.id;
            end if;
            
            -- Capture des données d'écriture
            if pstateW = S2 and Wvalid = '1' and Wready = '1' then
               write_data <= Wpayld.data;
               
               -- Écriture dans le registre approprié selon l'adresse
               case write_address(7 downto 0) is
                  when GPIO_DATA_ADDR(7 downto 0) =>
                     -- Écriture directe dans le registre de données
                     for i in 0 to 31 loop
                        if gpio_dir_reg(i) = '1' then
                           gpio_data_reg(i) <= Wpayld.data(i);
                        end if;
                     end loop;
                     Bpayld.bresp <= "00"; -- OKAY
                     
                  when GPIO_DIR_ADDR(7 downto 0) =>
                     gpio_dir_reg <= Wpayld.data;
                     Bpayld.bresp <= "00"; -- OKAY
                     
                  when GPIO_SET_ADDR(7 downto 0) =>
                     -- Set register: met à 1 les bits correspondants dans gpio_data_reg
                     gpio_set_reg <= Wpayld.data;
                     for i in 0 to 31 loop
                        if Wpayld.data(i) = '1' and gpio_dir_reg(i) = '1' then
                           gpio_data_reg(i) <= '1';
                        end if;
                     end loop;
                     Bpayld.bresp <= "00"; -- OKAY
                     
                  when GPIO_CLEAR_ADDR(7 downto 0) =>
                     -- Clear register: met à 0 les bits correspondants dans gpio_data_reg
                     gpio_clear_reg <= Wpayld.data;
                     for i in 0 to 31 loop
                        if Wpayld.data(i) = '1' and gpio_dir_reg(i) = '1' then
                           gpio_data_reg(i) <= '0';
                        end if;
                     end loop;
                     Bpayld.bresp <= "00"; -- OKAY
                     
                  when GPIO_INT_EN_ADDR(7 downto 0) =>
                     gpio_int_en_reg <= Wpayld.data;
                     Bpayld.bresp <= "00"; -- OKAY
                     
                  when others =>
                     Bpayld.bresp <= "11"; -- DECERR (adresse non supportée)
               end case;
               
               -- Mise à jour des sorties GPIO
               for i in 0 to 31 loop
                  if gpio_dir_reg(i) = '1' then
                     data_out(i) <= gpio_data_reg(i);
                  else
                     data_out(i) <= 'Z'; -- High impedance pour les entrées
                  end if;
               end loop;
               
               -- Détection d'interruption (exemple: front montant sur les entrées)
               for i in 0 to 31 loop
                  if gpio_int_en_reg(i) = '1' and gpio_dir_reg(i) = '0' then
                     -- Logique simple de détection d'interruption
                     -- À compléter selon les besoins
                     if data_in(i) = '1' then
                        gpio_int_status(i) <= '1';
                     end if;
                  else
                     gpio_int_status(i) <= '0';
                  end if;
               end loop;
            end if;
         end if;
      end if;
   end process;

end a;