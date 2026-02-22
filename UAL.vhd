library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;  -- Required for unsigned arithmetic

-------- entité -------------
entity ual is
    Port ( 
        A, B    : in std_logic_vector(15 downto 0);  
        S       : out std_logic_vector(15 downto 0); 
        alufs   : in std_logic_vector(3 downto 0)  -- <-- This was missing a semicolon before
    );
end ual;

architecture Behavioral of ual is
   
begin
    -- Process to select and perform the operation based on alufs
    process (A, B, alufs)
    begin
        case alufs is
            when "0000" =>
                S <= B;

            when "0001" =>
                S <= std_logic_vector(unsigned(A) - unsigned(B));

            when "0010" =>
                S <= std_logic_vector(unsigned(A) + unsigned(B));

            when "0011" =>
                S <= std_logic_vector(unsigned(B) + 1);

            when others =>
                S <= (others => '0');
        end case;

        
    end process;
end Behavioral;





