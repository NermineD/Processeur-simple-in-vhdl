library ieee;
use ieee.std_logic_1164.ALL;

entity multiplicateur is
port(
    a: in std_logic_vector(1 downto 0);
    b: in std_logic_vector(1 downto 0):
    p: out std_logic_vector(3 downto 0) );
end multiplicateur;

architecture multiplication of multiplicateur is
begin
  p[0] <= a[0] and b[0];
  p[1] <= (a[1] and b[0]) or (a[0]*b[1]);
  p[2] <= a[1] and b[1];
  p[3] <= a[0] and a[1] and b[0] and b[1];
end multiplication;


entity multiplicateur_tb is
end multiplicateur_tb;

architecture tb of multiplicateur_tb is

  component multiplicateur
     port(
         a: in std_logic_vector(1 downto 0);
         b: in std_logic_vector(1 downto 0):
         p: out std_logic_vector(3 downto 0) );
  end component;
signal A0_tb: in std_logic;
signal A1_tb: in std_logic;
signal B0_tb: in std_logic;
signal B1_tb: in std_logic;
signal P0_tb: out std_logic;
signal P1_tb: out std_logic;
signal P2_tb: out std_logic;
signal P3_tb: out std_logic;
begin
  A0_tb <= a[0];
  A1_tb <= a[1];
  B0_tb <= b[0];
  B1_tb <= b[1];
  P0_tb <= p[0];
  P1_tb <= p[1];
  P2_tb <= p[2];
  P3_tb <= p[3];
  
  A0_tb <= '0';
  A1_tb <= '1';
  B0_tb <= '1';
  B1_tb <= '1';
  wait for 20 ns;
  A0_tb <= '1';
  A1_tb <= '0';
  B0_tb <= '1';
  B1_tb <= '1';
  wait for 20 ns;
  A0_tb <= '1';
  A1_tb <= '0';
  B0_tb <= '0';
  B1_tb <= '1';
  wait for 20 ns;

end tb;