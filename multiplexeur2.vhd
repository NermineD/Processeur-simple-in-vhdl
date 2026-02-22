library ieee;
use ieee.std_logic_1164.all;

-- Entity
entity muxB is
    port(
        SelB : in std_logic;
        n : in std_logic_vector(15 downto 0);
        L : in std_logic_vector(11 downto 0);
        B    : out std_logic_vector(15 downto 0)
    );
end muxB;

---------Architecture------------
architecture comp_muxB of muxB is
begin
    process(L, n, SelB)
    begin
        if SelB = '0' then
            B <= "0000" & L;
        else
            B <= n;
        end if;
    end process;
end comp_muxB;








-- Architecture
--architecture comp_muxB of muxB is
--signal SelB_vec : std_logic_vector(15 downto 0);
--begin
--    P2: process(L, n, SelB)
--    begin
--     SelB_vec <= (others => SelB);
--     B<= (not(selB_vec)and L) OR (selB_vec and n) ;
--    end process P2;
--end comp_muxB;

