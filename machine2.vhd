library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control is
    Port (
        clk     : in  std_logic;
        reset   : in  std_logic;
        opcode  : in  std_logic_vector(3 downto 0);
        acc_Z    : in  std_logic;
        acc_15   : in  std_logic;

        RnW     : out std_logic;
        selA    : out std_logic;
        selB    : out std_logic;
        pc_id   : out std_logic;
        ir_id   : out std_logic;
        acc_id  : out std_logic;
        acc_oe  : out std_logic;
        alufs   : out std_logic_vector(2 downto 0)
    );
end control;

architecture Behavioral of control is
    type state_type is (FETCH, DECODE, EXECUTE, STOP);
    signal state : state_type := FETCH;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            state   <= FETCH;
            RnW     <= '0'; selA <= '0'; 
            selB <= '0';
            pc_id   <= '0'; 
            ir_id <= '0'; 
            acc_id <= '0';
            acc_oe  <= '0'; alufs <= "000";

        elsif (clk'event and clk = '1') then
            case state is

                when FETCH =>
                    selA   <= '0'; 
                    selB   <= '0';
                    RnW    <= '1';
                    pc_id  <= '1'; 
                    ir_id   <= '1';
                    acc_id <= '0'; 
                    acc_oe  <= '0';
                    alufs  <= "011";
                    state  <= DECODE;

                when DECODE =>
                    case opcode is
                        when "0000" => -- LDA
                            selA   <= '1'; 
                            selB   <= '1';
                            RnW    <= '1'; 
                            alufs  <= "000";
                            state  <= EXECUTE;

                        when "0010" => -- ADD
                            selA   <= '1'; 
                            selB   <= '1';
                            RnW    <= '1'; 
                            alufs  <= "010";
                            state  <= EXECUTE;

                        when "0011" => -- SUB
                            selA   <= '1'; 
                            selB   <= '1';
                            RnW    <= '1'; 
                            alufs  <= "001";
                            state  <= EXECUTE;

                        when "0001" => -- STO
                            selA   <= '1';
                            RnW    <= '0'; 
                            acc_oe <= '1';
                            state  <= EXECUTE;

                        when "0100" => -- JMP
                            selA   <= '1';
                            RnW    <= '1'; 
                            acc_oe <= '0';
                            pc_id  <= '1';
                            state  <= EXECUTE;

                        when "0101" => -- JGE
                            selA   <= '1';
                            RnW    <= '1'; 
                            acc_oe <= '0';
                            if acc_15 = '0' then
                                pc_id <= '1';
                            else
                                pc_id <= '0';
                            end if;
                            state  <= EXECUTE;

                        when "0110" => -- JNE
                            selA   <= '1';
                            RnW    <= '1'; 
                            acc_oe <= '0';
                            if acc_Z = '1' then
                                pc_id <= '1';
                            else
                                pc_id <= '0';
                            end if;
                            state  <= EXECUTE;

                        when "0111" => -- STP
                            selA   <= '0'; 
                            selB <= '0';
                            RnW    <= '1'; 
                            acc_oe <= '0';
                            state  <= STOP;

                        when others =>
                            state  <= FETCH;
                    end case;

                when EXECUTE =>
                    case opcode is
                        when "0000" => -- LDA
                            acc_id <= '1';

                        when "0001" => -- STO
                            RnW    <= '0'; 
                            acc_oe <= '1';

                        when "0010" => -- ADD
                            acc_oe <= '1'; acc_id <= '1';

                        when "0011" => -- SUB
                            acc_oe <= '1'; acc_id <= '1';

                        when "0100" => -- JMP
                            pc_id  <= '1';

                        when "0101" => -- JGE
                            if acc_15 = '0' then
                                pc_id <= '1';
                            else
                                pc_id <= '0';
                            end if;

                        when "0110" => -- JNE
                            if acc_Z = '1' then
                                pc_id <= '1';
                            else
                                pc_id <= '0';
                            end if;

                        when "0111" => -- STP
                            pc_id  <= '0';
                            state  <= STOP;

                        when others =>
                            null;
                    end case;
                    -- Retour à FETCH si pas STOP
                    if state /= STOP then
                        state <= FETCH;
                    end if;

                when STOP =>
                    null;
            end case;
        end if;
    end process;
end Behavioral;
