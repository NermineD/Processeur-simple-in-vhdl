library ieee;
use ieee.std_logic_1164.all;

entity tri_state_buffer is
    port(
        D      : in  std_logic_vector(15 downto 0);  -- input signal
        acc_oe : in  std_logic;                      -- output enable
        Y      : out std_logic_vector(15 downto 0)   -- output
    );
end tri_state_buffer;

architecture Behavioral of tri_state_buffer is
begin
    Y <= D when acc_oe = '1' else (others => 'Z');
end Behavioral;

