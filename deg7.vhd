library ieee;
use ieee.std_logic_1164.all;

--------- entité ------------
entity Dec7seg is
port (
	Z : in std_logic_vector(3 downto 0);
	CodeHex : out std_logic_vector(6 downto 0));
end Dec7seg;
-----------------------------
--------- architecture -----------
architecture comp7seg of Dec7seg is
begin
P2 : process(Z)
begin
case Z is
when "0000"=> CodeHex<="1000000";--0 
when "0001"=> CodeHex<="1111001";--1
when "0010"=> CodeHex<="0100100";--2
when "0011"=> CodeHex<="0110000";--3
when "0100"=> CodeHex<="0011001";--4
when "0101"=> CodeHex<="0010010";--5
when "0110"=> CodeHex<="0000010";--6
when "0111"=> CodeHex<="1111000";--7
when "1000"=> CodeHex<="0000000";--8
when "1001"=> CodeHex<="0010000";--9
when "1010"=> CodeHex<="0001000";--10
when "1011"=> CodeHex<="0000011";--11
when "1100"=> CodeHex<="1000110";--12
when "1101"=> CodeHex<="0100001";--13
when "1110"=> CodeHex<="0000110";--14
when "1111"=> CodeHex<="0001110";--15
when others => CodeHex<="1111111";--autre
end case;
end process P2;
end comp7seg;

