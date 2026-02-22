library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- Entity
entity machine is
    Port ( 
        rslt     : in std_logic; 
        clk      : in std_logic; 
        opcode   : in std_logic_vector(3 downto 0); 
        acc_z    : in std_logic;                       
        acc_15   : in std_logic;
        acc_id   : out std_logic; 
        pc_id    : out std_logic;
        ir_id    : out std_logic;
        acc_oe   : out std_logic; 
        alufs    : out std_logic_vector(3 downto 0);
        SelA     : out std_logic;
        SelB     : out std_logic; 
        RnW      : out std_logic
    );
end machine;

architecture control_arch of machine is
    type state_type is (Fetch, Decode, Execute);
    signal state, next_state : state_type;
begin

    -- State register
    process(clk, rslt)
    begin
        if rslt = '1' then
            state <= Fetch;
        elsif rising_edge(clk) then
            state <= next_state;
        end if;
    end process;

    -- Next state logic
    process(state)
    begin
        case state is
            when Fetch =>
                next_state <= Decode;
            when Decode =>
                next_state <= Execute;
            when Execute =>
                next_state <= Fetch;
        end case;
    end process;

    -- Output logic
    process(state, opcode, acc_z, acc_15)
    begin
        -- Default values
        acc_id  <= '0';
        pc_id   <= '0';
        ir_id   <= '0';
        acc_oe  <= '0';
        alufs   <= (others => '0');
        SelA    <= '0';
        SelB    <= '0';
        RnW     <= '1';  -- Assume default to Read

        case state is
            when Fetch =>
                SelA    <= '0';
                RnW    <= '1';   -- read from memory
                ir_id  <= '1';   -- load IR
                SelB    <= '0';
                alufs   <= "0000";  -- ALU select code for ADD+1
                pc_id  <= '1';   -- load PC
                
                
                

            when Decode =>
                -- No control, decode happens in Execute
                null;

            when Execute =>
                case opcode is
                    when "0000" => -- Load
                        SelA    <= '1';
                        RnW    <= '1';   -- read from memory
                        SelB    <= '1';
                        alufs   <= "0000";  -- ALU select code for ADD+1
                        acc_id  <= '1';
                     
                  
                    when "0001" => -- STO
                        acc_oe <= '1';
                        alufs   <= "0000";  
                        SelA    <= '0';
                        pc_id  <= '1';
                        RnW    <= '0';

                    when "0010" => -- ADD
                        SelA    <= '1';
                        RnW    <= '1';   -- read from memory
                        SelB    <= '1';
                        alufs   <= "0010";     
                        
                    when "0011" => -- SUB
                        SelA    <= '1';
                        RnW    <= '1';   -- read from memory
                        SelB    <= '1';
                        alufs   <= "0001";
;     
                    when "0100" => --JMP
                        acc_id  <= '1';
                        alufs   <= "0001";  
                        SelA    <= '1';
                        SelB    <= '0';
                        acc_oe  <= '1';
                    when "0101" => --JGE
                        acc_id  <= '1';
                        alufs   <= "0001";  
                        SelA    <= '1';
                        SelB    <= '0';
                        acc_oe  <= '1';
                    when "0110" => -- JNE
                        acc_id  <= '1';
                        alufs   <= "0001";  
                        SelA    <= '1';
                        SelB    <= '0';
                        acc_oe  <= '1';
                    when "0111" => -- STP
                        acc_id  <= '1';
                        alufs   <= "0001";  
                        SelA    <= '1';
                        SelB    <= '0';
                        acc_oe  <= '1';
                    
                    when others =>
                        null;
                end case;
        end case;
    end process;

end control_arch;

