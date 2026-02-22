library IEEE;
use IEEE.STD_LOGIC_1164.all;  


entity full_add is
port ( A : in STD_LOGIC; 
       B : in STD_LOGIC;
       Cin : in STD_LOGIC;
       S : out STD_LOGIC;
       Cout : out STD_LOGIC);
 end full_add;


 architecture behavior of full_add is  
 begin  
 S<= A xor B xor Cin;
 Cout<= (A and B) or (Cin and (A xor B));
 end behavior;  

