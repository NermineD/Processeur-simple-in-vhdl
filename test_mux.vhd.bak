library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

---------Entity-----------
entity test_mux is
end test_mux;
---------Architecture--------------
architecture testmux of test_mux is
component muxA is
    port(
        SelA : in std_logic;
        D, Y : in std_logic_vector (11 downto 0);
        L    : out std_logic_vector (11 downto 0)
    );
end component;
      -----signaux-----
signal SelA :  std_logic ;
signal D, Y :  std_logic_vector (11 downto 0);
signal L    :  std_logic_vector (11 downto 0);
begin
TM:muxA port map(SelA,D,Y,L);
--------Stimuli------
    stimuli: process
    begin
        -- le resultat est D
        SelA <= '0';
        D <= "000000000010";
        Y <= "000000000011";
        wait for 1 ns;

        -- le resultat est Y
        SelA <= '1';
        D <= "100000000000";
        Y <= "000000110000";
        wait for 1 ns;

        wait;
    end process;

end testmux;