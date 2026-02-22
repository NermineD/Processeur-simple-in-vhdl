library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Accumulateur is
    Port ( 
           S       : in  std_logic_vector(15 downto 0);  
           A       : out std_logic_vector(15 downto 0); 
           acc_id  : in  std_logic;  
           acc_z   : out std_logic;                       
           acc_15  : out std_logic                        
           );
end Accumulateur;

architecture Behavioral of Accumulateur is
    signal acc_reg : std_logic_vector(15 downto 0) := (others => '0');
begin
    -- Update accumulator when acc_id = '1'
    process(acc_id, S)
    begin
        if acc_id = '1' then
            acc_reg <= S after 100 ps;
        end if;
    end process;

    -- Drive outputs
    A       <= acc_reg;
    acc_z   <= '1' when acc_reg = x"0000" else '0';
    acc_15  <= acc_reg(15);
end Behavioral;
