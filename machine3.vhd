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
    type state_type is (A, A1, B, C, D, D1, E, E1, F, F1, G, G1, H, H1, STOP);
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
                next_state <= A1;
                

            when A1 =>
                case opcode is
                    when "0111" => -- STP
                        next_state <= A;
                    when "0100" => -- JMP
                        next_state <= C;
                    when "0101" => -- JGE
                        if acc_15 = '0' then
                            next_state <= C;
                        else
                            next_state <= B;
                        end if;
                        
                    when "0110" => -- JNE
                        if acc_z = '0' then
                            next_state <= C;
                        else
                            next_state <= B;
                        end if;
                    when others =>
                        next_state <= B;
                end case;

            when B =>
                case opcode is
                  when "0110" => -- JNE
                     if acc_z = '1' then
                            next_state <= A;
                     end if;
                  when "0101" => -- JGE
                     if acc_15 = '1' then
                            next_state <= A;
                     end if;
                when others =>
                        next_state <= C;
                end case;

            when C =>
                case opcode is
                    when "0010" => next_state <= F;
                    when "0011" => next_state <= G;
                    when "0000" => next_state <= E;
                    when "0001" => next_state <= D;
                    when "0101" => next_state <= H;
                    when "0100" => next_state <= H;
                    when others => next_state <= A;
                end case;

            when D =>
                next_state <= D1;
            when F =>
                next_state <= F1;
            when G =>
                next_state <= G1;
            when E =>
                next_state <= E1;
            when H =>
                next_state <= H1;
            

            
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
                SelA   <= '0';
                ir_id  <= '0';
                

            when A1 =>
                RnW    <= '1';
                SelA   <= '0';
                SelB   <= '0';
                pc_id  <= '0';
                ir_id  <= '1';
                acc_oe <= '0';

            when B =>
                RnW    <= '1';
                pc_id  <= '1';
                acc_oe <= '0';
                alufs  <= "0011";


            when C =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '0';
                acc_oe <= '0';

            when E => -- LDA
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '0';
                acc_oe <= '0';
                alufs  <= "0000";

            

            when D => -- STO
                RnW    <= '0';
                SelA   <= '1';
                acc_oe <= '0';

            

            when E1 => -- LDA
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                acc_oe <= '0';
                alufs  <= "0000";

            when F =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '0';
                acc_oe <= '0';
                alufs  <= "0010";

            when G =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '0';
                acc_oe <= '0';
                alufs  <= "0001";

            when F1 =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                acc_oe <= '0';
                alufs  <= "0010";
            when G1 =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '1';
                acc_id <= '1';
                acc_oe <= '0';
                alufs  <= "0001";

            when D1 =>
                RnW    <= '0';
                SelA   <= '1';
                acc_oe <= '1';

            when H =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '0';
                pc_id  <= '0';
                acc_oe <= '0';
                alufs  <= "0000";
            when H1 =>
                RnW    <= '1';
                SelA   <= '1';
                SelB   <= '0';
                pc_id  <= '1';
                acc_oe <= '0';
                alufs  <= "0000";

            when STOP =>
                null;
        end case;
    end process;

end Behavioral;
