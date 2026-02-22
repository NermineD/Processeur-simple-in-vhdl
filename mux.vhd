library ieee;
use ieee.std_logic_1164.all;

entity mux is
port( Sel : in std_logic;
	D,Y : in std_logic_vector(3 downto 0);
	Z : out std_logic_vector(3 downto 0));
end mux;

architecture comp of mux is
begin
P1: process(D,Y,Sel)
begin
if (Sel='0')then
	Z<=D;
else
	Z<=Y;
end if;
end process P1;
end comp;
De

