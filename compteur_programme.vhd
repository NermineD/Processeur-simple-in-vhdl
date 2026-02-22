library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pc is
    port(
        pc_id : in std_logic;
        S     : in std_logic_vector (15 downto 0);
        D     : out std_logic_vector (11 downto 0)
    );
end pc;

architecture Behavioral of pc is
    signal current_pc : std_logic_vector(11 downto 0) := (others => '0');
begin
    process (pc_id, S)
    begin
        if pc_id = '1' then
            current_pc <= S(11 downto 0) after 100 ps;
        


        end if;
    end process;

    D <= current_pc;
end Behavioral;
