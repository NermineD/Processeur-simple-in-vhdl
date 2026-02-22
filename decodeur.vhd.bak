library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sequencer is
    port(
        clk    : in std_logic;
        reset  : in std_logic;
        step   : out std_logic_vector(1 downto 0)  -- 2-bit step counter (00=FETCH, 01=DECODE, 10=EXECUTE)
    );
end sequencer;

architecture Behavioral of sequencer is
    signal current_step : std_logic_vector(1 downto 0) := "00";
begin
    process(clk, reset)
    begin
        if reset = '1' then
            current_step <= "00";
        elsif rising_edge(clk) then
            if current_step = "10" then
                current_step <= "00"; -- Loop back to FETCH after EXECUTE
            else
                current_step <= std_logic_vector(unsigned(current_step) + 1);
            end if;
        end if;
    end process;

    step <= current_step;
end Behavioral;

