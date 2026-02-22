library ieee;  
use ieee.std_logic_1164.all;  

---------- L'entitée -------------
entity full_add_tb is
end full_add_tb;  
----------------------------    
architecture test of full_add_tb is
   
-- composant à tester ------
component full_add 
port(  
      A : in std_logic;  
      B : in std_logic;
      Cin : in std_logic;
      S : out std_logic;
      Cout : out std_logic
     );  
end component;
----------------------------    
-- déclaration des signaux de test
   ------ les entrées ----------  
   signal A_tb : std_logic := '0';  
   signal B_tb : std_logic := '0';
   signal Cin_tb : std_logic := '0';
   ---------------------------------
   -------- les sorties ----------  
   signal S_tb : std_logic;
   signal Cout_tb : std_logic;
   ---------------------------------
----------------------------    
 begin  
--instanciation du composant à tester DUT(Design Under Test)

   DUT: full_add port map (  
      A => A_tb,  
      B => B_tb,
      Cin => Cin_tb,
      S => S_tb,
      Cout => Cout_tb
     );  

--création des signaux de test

   process  
   begin            

      A_tb <= '0';B_tb <= '0';Cin_tb <= '0'; --000
      wait for 200 ps;  
      A_tb <= '1';B_tb <= '0';Cin_tb <= '0'; --100
      wait for 200 ps;  
      A_tb <= '0';B_tb <= '1';Cin_tb <= '0'; --010
      wait for 200 ps;  
      A_tb <= '0';B_tb <= '0';Cin_tb <= '1'; --001
      wait for 200 ps;  

   end process;  
----------------------------   
end;  

