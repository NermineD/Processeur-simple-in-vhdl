library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity FSM2 is
    Port (
        reset     : in  std_logic;
        clk       : in  std_logic;
        opcode    : in  std_logic_vector(3 downto 0);
        acc_z     : in  std_logic;
        acc_15    : in  std_logic;
        acc_id    : out std_logic;
        pc_id     : out std_logic;
        ir_id     : out std_logic;
        acc_oe    : out std_logic;
        alufs     : out std_logic_vector(3 downto 0);
        SelA      : out std_logic;
        SelB      : out std_logic;
        RnW       : out std_logic
    );
end FSM2;

architecture structural of FSM2 is
    type state_type is (FETCH, DECODE, EXECUTE, HALT, RST);
    signal curr_state, next_state : state_type := FETCH;
begin

    -- State register
    state_reg: process(clk, reset)
    begin
        if reset = '1' then
            curr_state <= RST;
        elsif rising_edge(clk) then
            curr_state <= next_state;
        end if;
    end process;

    -- Next state logic
    next_state <=
        HALT    when (curr_state = DECODE and opcode = "0111") else
        EXECUTE when (curr_state = DECODE and opcode /= "0111") else
        DECODE  when (curr_state = FETCH) else
        FETCH   when (curr_state = EXECUTE or curr_state = RST) else
        RST;

    -- Output logic
    output_logic: process(curr_state, opcode, acc_z, acc_15)
    begin
        -- Default values
        SelA   <= '0';
        SelB   <= '0';
        RnW    <= '1';
        pc_id  <= '0';
        ir_id  <= '0';
        acc_id <= '0';
        acc_oe <= '0';
        alufs  <= "0000";

        case curr_state is
            when FETCH =>
                ir_id <= '1';
            when DECODE =>
                case opcode is
                    when "0000" => -- LDA
                        SelA <= '1';
                        SelB <= '1';
                        pc_id <= '1';
                    when "0001" => -- STO
                        RnW <= '0';
                        SelA <= '1';
                        pc_id <= '1';
                        acc_oe <= '1';
                    when "0010" => -- ADD
                        SelA <= '1';
                        SelB <= '1';
                        pc_id <= '1';
                    when "0011" => -- SUB
                        SelA <= '1';
                        SelB <= '1';
                        pc_id <= '1';
                    when "0100" => -- JMP
                        pc_id <= '1';
                    when "0101" => -- JGE
                        if acc_15 = '1' then
                            pc_id <= '1';
                        end if;
                    when "0110" => -- JNE
                        if acc_z = '0' then
                            pc_id <= '1';
                        end if;
                    when "0111" => -- STP
                        null;
                    when others =>
                        null;
                end case;
            when EXECUTE =>
                case opcode is
                    when "0000" => acc_id <= '1';       -- LDA
                    when "0001" => acc_id <= '1';       -- STO
                    when "0010" =>                       -- ADD
                        acc_id <= '1';
                        alufs <= "0010";
                    when "0011" =>                       -- SUB
                        acc_id <= '1';
                        alufs <= "0001";
                    when others =>
                        null;
                end case;
            when HALT =>
                null;
            when RST =>
                null;
        end case;
    end process;

end structural;

