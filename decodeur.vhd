library ieee;
use ieee.std_logic_1164.all;

entity decoder is
    port(
        opcode     : in std_logic_vector(3 downto 0);
        acc_id     : out std_logic;
        alufs      : out std_logic_vector(3 downto 0);
        acc_oe     : out std_logic;
        write_ram  : out std_logic;
        read_ram   : out std_logic
    );
end decoder;

architecture Behavioral of decoder is
begin
    process(opcode)
    begin
        -- default values
        acc_id    <= '0';
        alufs     <= "0000";
        acc_oe    <= '0';
        write_ram <= '0';
        read_ram  <= '0';

        case opcode is
            when "0000" =>  -- LOAD
                read_ram  <= '1';
                acc_id    <= '1';

            when "0001" =>  -- STORE
                write_ram <= '1';
                acc_oe    <= '1';

            when "0010" =>  -- ADD
                acc_id    <= '1';
                read_ram  <= '1';
                alufs     <= "0010";

            when "0011" =>  -- SUB
                acc_id    <= '1';
                read_ram  <= '1';
                alufs     <= "0001";

            when others =>
                -- Do nothing
                null;
        end case;
    end process;
end Behavioral;

