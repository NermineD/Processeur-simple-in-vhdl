library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit2 is
    Port (
        reset    : in  std_logic;
        clk     : in  std_logic;
        opcode  : in  std_logic_vector(3 downto 0);
        acc_z   : in  std_logic;
        acc_15  : in  std_logic;

        acc_id  : out std_logic;
        pc_id   : out std_logic;
        ir_id   : out std_logic;
        acc_oe  : out std_logic;
        alufs   : out std_logic_vector(3 downto 0);
        SelA    : out std_logic;
        SelB    : out std_logic;
        RnW     : out std_logic
    );
end control_unit2;

architecture Behavioral of control_unit2 is
    type state_type is (A, A1, B, B1, C, C1, C2, D, E, E1, F, F1, G, G1, STOP);
    signal state, next_state : state_type;
begin

    -- Sequential process for state update
    process(clk, reset)
    begin
        if reset = '1' then
            state <= A;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Combinational process for next_state logic
    process(state, opcode, acc_z, acc_15)
    begin
        case state is
            when A =>
                if opcode = "0111" then
                    next_state <= A;
                else
                    next_state <= A1;
                end if;

            when A1 =>
                case opcode is
                    when "0101" => -- JGE
                        if acc_z = '1' and acc_15 = '1' then
                            next_state <= F;
                        else
                            next_state <= B;
                        end if;
                    when "0110" => -- JNE
                        if acc_z = '0' and acc_15 = '0' then
                            next_state <= G;
                        else
                            next_state <= B;
                        end if;
                    when others =>
                        next_state <= B;
                end case;

            when B =>
                next_state <= B1;

            when B1 =>
                case opcode is
                    when "0010" => next_state <= C;
                    when "0011" => next_state <= C;
                    when "0000" => next_state <= C;
                    when "0001" => next_state <= E;
                    when others => next_state <= A;
                end case;

            when C =>
                case opcode is
                    when "0010" => next_state <= C1;
                    when "0011" => next_state <= C2;
                    when "0000" => next_state <= D;
                    when others => next_state <= A;
                end case;

            when D =>
                next_state <= A;
            when C1 =>
                next_state <= A;
            when C2 =>
                next_state <= A;
            when E1 =>
                next_state <= A;
            when F1 =>
                next_state <= A;
            when G1 =>
                next_state <= A;

            when E =>
                next_state <= E1;

            when F =>
                if acc_15 = '0' then
                    next_state <= F1;
                else
                    next_state <= A;
                end if;

            when G =>
                if acc_z = '0' then
                    next_state <= G1;
                else
                    next_state <= A;
                end if;

            when STOP =>
                next_state <= STOP;

            when others =>
                next_state <= A;
        end case;
    end process;

    -- Output logic based on state
    process(state)
    begin
        -- Default values
        RnW    <= '0';
        SelA   <= '0';
        SelB   <= '0';
        pc_id  <= '0';
        ir_id  <= '0';
        acc_id <= '0';
        acc_oe <= '0';
        alufs  <= "0000";

        case state is
            when A =>
                RnW    <= '1';

            when A1 =>
                RnW    <= '1';
                ir_id  <= '1';

            when B =>
                RnW    <= '0';
                alufs  <= "0011";

            when B1 =>
                RnW    <= '0';
                pc_id  <= '1';
                alufs  <= "0011";

            when C =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';

            when C1 => -- LDA
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                alufs  <= "0010";

            when C2 => -- STA
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                alufs  <= "0001";

            when D => -- ADD
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';

            when E =>
                RnW    <= '0';
                SelA   <= '1';
                acc_oe <= '1';

            when E1 =>
                RnW    <= '1';
                SelA   <= '1';
                acc_oe <= '1';

            when F =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
            when G =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
            when F1 =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
                pc_id  <= '1';
            when G1 =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
                pc_id  <= '1';

            when STOP =>
                null;
        end case;
    end process;

end Behaviorallibrary IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit2 is
    Port (
        reset    : in  std_logic;
        clk     : in  std_logic;
        opcode  : in  std_logic_vector(3 downto 0);
        acc_z   : in  std_logic;
        acc_15  : in  std_logic;

        acc_id  : out std_logic;
        pc_id   : out std_logic;
        ir_id   : out std_logic;
        acc_oe  : out std_logic;
        alufs   : out std_logic_vector(3 downto 0);
        SelA    : out std_logic;
        SelB    : out std_logic;
        RnW     : out std_logic
    );
end control_unit2;

architecture Behavioral of control_unit2 is
    type state_type is (A, A1, B, B1, C, C1, C2, D, E, E1, F, F1, G, G1, STOP);
    signal state, next_state : state_type;
begin

    -- Sequential process for state update
    process(clk, reset)
    begin
        if reset = '1' then
            state <= A;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Combinational process for next_state logic
    process(state, opcode, acc_z, acc_15)
    begin
        case state is
            when A =>
                if opcode = "0111" then
                    next_state <= A;
                else
                    next_state <= A1;
                end if;

            when A1 =>
                case opcode is
                    when "0101" => -- JGE
                        if acc_z = '1' and acc_15 = '1' then
                            next_state <= F;
                        else
                            next_state <= B;
                        end if;
                    when "0110" => -- JNE
                        if acc_z = '0' and acc_15 = '0' then
                            next_state <= G;
                        else
                            next_state <= B;
                        end if;
                    when others =>
                        next_state <= B;
                end case;

            when B =>
                next_state <= B1;

            when B1 =>
                case opcode is
                    when "0010" => next_state <= C;
                    when "0011" => next_state <= C;
                    when "0000" => next_state <= C;
                    when "0001" => next_state <= E;
                    when others => next_state <= A;
                end case;

            when C =>
                case opcode is
                    when "0010" => next_state <= C1;
                    when "0011" => next_state <= C2;
                    when "0000" => next_state <= D;
                    when others => next_state <= A;
                end case;

            when D =>
                next_state <= A;
            when C1 =>
                next_state <= A;
            when C2 =>
                next_state <= A;
            when E1 =>
                next_state <= A;
            when F1 =>
                next_state <= A;
            when G1 =>
                next_state <= A;

            when E =>
                next_state <= E1;

            when F =>
                if acc_15 = '0' then
                    next_state <= F1;
                else
                    next_state <= A;
                end if;

            when G =>
                if acc_z = '0' then
                    next_state <= G1;
                else
                    next_state <= A;
                end if;

            when STOP =>
                next_state <= STOP;

            when others =>
                next_state <= A;
        end case;
    end process;

    -- Output logic based on state
    process(state)
    begin
        -- Default values
        RnW    <= '0';
        SelA   <= '0';
        SelB   <= '0';
        pc_id  <= '0';
        ir_id  <= '0';
        acc_id <= '0';
        acc_oe <= '0';
        alufs  <= "0000";

        case state is
            when A =>
                RnW    <= '1';

            when A1 =>
                RnW    <= '1';
                ir_id  <= '1';

            when B =>
                RnW    <= '0';
                alufs  <= "0011";

            when B1 =>
                RnW    <= '0';
                pc_id  <= '1';
                alufs  <= "0011";

            when C =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';

            when C1 => -- LDA
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                alufs  <= "0010";

            when C2 => -- STA
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                alufs  <= "0001";

            when D => -- ADD
                RnW    <= '0';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';

            when E =>
                RnW    <= '0';
                SelA   <= '1';
                acc_oe <= '1';

            when E1 =>
                RnW    <= '1';
                SelA   <= '1';
                acc_oe <= '1';

            when F =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
            when G =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
            when F1 =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
                pc_id  <= '1';
            when G1 =>
                RnW    <= '0';
                SelA   <= '0';
                SelB   <= '1';
                pc_id  <= '1';

            when STOP =>
                null;
        end case;
    end process;

end Behavioral
