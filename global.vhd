library ieee;
use ieee.std_logic_1164.all;

-- entité globale
entity global is
port(
	Fct : in std_logic_vector(2 downto 0);
	Sel : in std_logic;
	D : in std_logic_vector(3 downto 0);
	CodeHex : out std_logic_vector(6 downto 0));
end global;
-- architecture de l'entité globale
architecture comp_global of global is
--signal Y et Z
signal Y,Z : std_logic_vector(3 downto 0);
-- les modules: mux, dec7seg et shifter
component mux is
port( Sel : in std_logic;
	D,Y : in std_logic_vector(3 downto 0);
	Z : out std_logic_vector(3 downto 0));
end component;

component Dec7seg is
port (
	Z : in std_logic_vector(3 downto 0);
	CodeHex : out std_logic_vector(6 downto 0));
end component;

component shifter is
port(
	Fct :in std_logic_vector(2 downto 0);
	D: in std_logic_vector(3 downto 0);
	Y: out std_logic_vector(3 downto 0));
end component;

--début de l'architecture
begin
result_shifter : shifter port map(Fct,D,Y);
result_mux : mux port map(Sel,D,Y,Z);
result_Dec7seg : Dec7seg port map(Z,CodeHex);
end comp_global;

