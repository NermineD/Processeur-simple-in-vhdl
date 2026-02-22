library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

----------Entity---------
entity muxA is
    port(
        SelA : in std_logic;
        D, Y : in std_logic_vector (11 downto 0);
        L    : out std_logic_vector (11 downto 0)
    );
end muxA;



---------Architecture------------
architecture comp_mux of muxA is
begin
    process(D, Y, SelA)
    begin
        if SelA = '0' then
            L <= D;
        else
            L <= Y;
        end if;
    end process;
end comp_mux;









-- Architecture
--architecture comp_mux2 of muxA is
--begin
--    process(D, Y, SelA)
--        variable SelA_vec : std_logic_vector(11 downto 0);
--    begin
--        SelA_vec := (others => SelA);
--        L <= (D and not SelA_vec) or (Y and SelA_vec);
--    end process;
--end comp_mux2;