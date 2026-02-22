library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;  -- for using unsigned operations

-- Testbench for global entity
entity tb_global is
end tb_global;

architecture sim of tb_global is
    -- Declare signals to connect to the ports of the global entity
    signal Fct : std_logic_vector(2 downto 0) := "000";  -- Function control
    signal Sel : std_logic := '0';                        -- Selection signal
    signal D : std_logic_vector(3 downto 0) := "0000";    -- 4-bit data input
    signal CodeHex : std_logic_vector(6 downto 0);         -- 7-segment display output

    -- Component declaration for the global entity
    component global
    port(
        Fct : in std_logic_vector(2 downto 0);
        Sel : in std_logic;
        D : in std_logic_vector(3 downto 0);
        CodeHex : out std_logic_vector(6 downto 0)
    );
    end component;

begin
    -- Instantiate the global entity
    uut: global port map (
        Fct => Fct,
        Sel => Sel,
        D => D,
        CodeHex => CodeHex
    );

    -- Test process
    process
    begin
        -- Test Case 1: Test with Sel = 0, Fct = "000", D = "0001"
        Fct <= "000"; Sel <= '0'; D <= "0001";
        wait for 10 ns;  -- Wait for 10 ns to observe output
        
        -- Test Case 2: Test with Sel = 1, Fct = "001", D = "0010"
        Fct <= "001"; Sel <= '1'; D <= "0010";
        wait for 10 ns;

        -- Test Case 3: Test with Sel = 0, Fct = "010", D = "0101"
        Fct <= "010"; Sel <= '0'; D <= "0101";
        wait for 10 ns;

        -- Test Case 4: Test with Sel = 1, Fct = "011", D = "0110"
        Fct <= "011"; Sel <= '1'; D <= "0110";
        wait for 10 ns;

        -- Test Case 5: Test with Sel = 0, Fct = "100", D = "1001"
        Fct <= "100"; Sel <= '0'; D <= "1001";
        wait for 10 ns;

        -- Test Case 6: Test with Sel = 1, Fct = "101", D = "1010"
        Fct <= "101"; Sel <= '1'; D <= "1010";
        wait for 10 ns;

        -- Test Case 7: Test with Sel = 0, Fct = "110", D = "1101"
        Fct <= "110"; Sel <= '0'; D <= "1101";
        wait for 10 ns;

        -- Test Case 8: Test with Sel = 1, Fct = "111", D = "1110"
        Fct <= "111"; Sel <= '1'; D <= "1110";
        wait for 10 ns;

        -- End of simulation
        wait;
    end process;
end sim;

