library IEEE;
use IEEE.STD_LOGIC_1164.all;  

---------- L'entitée -------------
entity nandgate is
port ( A : in std_logic;  
       B : in std_logic;
       C : in std_logic;
       S : out std_logic );
 end nandgate;
----------------------------------
---------- Architecture ----------
 architecture behavior of nandgate is  
 begin  
 S<= A nand B;
 end behavior; 

