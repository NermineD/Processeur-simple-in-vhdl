library ieee;
use ieee.std_logic_1164.all;

--------- entité ------------
entity shifter is
port(
	Fct :in std_logic_vector(2 downto 0);
	D: in std_logic_vector(3 downto 0);
	Y: out std_logic_vector(3 downto 0));
end shifter;
-----------------------------
---------- architecture ----------
architecture comp_shifter of shifter is
begin

P3:process(Fct,D)
begin

case Fct is
when "000" => Y <= '0' & D(3 downto 1);
when "001" => Y <= D(2 downto 0) & '0';
when "010" => Y <= (D(0),D(3),D(2),D(1));
when "011" => Y <= (D(2),D(1),D(0),D(3));
when others => Y <= D;
end case;

end process P3;

end comp_shifter;

