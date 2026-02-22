library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity RAM is
    port(
        Data    : inout std_logic_vector(15 downto 0);  -- 16-bit data bus
        Address : in std_logic_vector(11 downto 0);     -- 12-bit address
        RnW     : in std_logic                           -- 0 = Read, 1 = Write
    );
end RAM;

architecture Behavioral of RAM is
    type memory_array is array (0 to 4095) of std_logic_vector(15 downto 0);
    signal mem : memory_array := (
        -- Instructions
        0   => x"0800",
        1   => x"3801",
        2   => x"5004",
        3   => x"7000",
        4   => x"1800",
        5   => x"0803",
        6   => x"2802",
        7   => x"1802",
        8   => x"4000",

        -- Data (16-bit values)
        16#800# => x"000D",
        16#801# => x"0004",
        16#802# => x"0000",
        16#803# => x"0001",

        -- Rest initialized to 0
        others => (others => '0')
    );
begin
    -- Write process
    process(RnW, Address, Data)
    begin
        if RnW = '0' then
            mem(to_integer(unsigned(Address))) <= Data;
        end if;
    end process;

    -- Read operation: drive the bus only when RnW = '1'
    Data <= mem(to_integer(unsigned(Address))) when RnW = '1' else (others => 'Z');
end Behavioral;

