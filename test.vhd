library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_Processor is
-- Testbench entity has no ports
end tb_Processor;

architecture sim of tb_Processor is

    -- Signals to connect to Processor1
    signal clk   : std_logic := '0';
    signal reset : std_logic := '1';

begin

    -- Instantiate your Processor
    UUT: entity work.Processor1
        port map (
            clk   => clk,
            reset => reset
        );

    -- Clock generation (10 ns period)
    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
        end loop;
    end process;

    -- Reset generation
    reset_process: process
    begin
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait;
    end process;

    -- Optional: Display or monitor key signals during simulation
    monitor_process: process
    begin
        wait for 25 ns; -- wait for reset release
        report "Simulation started...";
        wait for 500 ns; -- simulation duration
        report "Simulation finished.";
        wait;
    end process;

end sim;

