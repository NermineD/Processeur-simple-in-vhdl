library ieee;
use ieee.std_logic_1164.all;
-------- entité -------------
entity ir is
    Port ( 
           n  : in std_logic_vector(15 downto 0);  
           Y : out std_logic_vector(11 downto 0); 
           ir_id   : in std_logic;  
           opcode    : out std_logic_vector(3 downto 0)                       
           );
end ir;

architecture Behavioral of ir is
    
begin
    process (ir_id, n)
    begin
        if (ir_id = '1') then
             
            Y <= n(11 downto 0);
            opcode <= n(15 downto 12); 
        end if;
        
    end process;
  
end Behavioral;