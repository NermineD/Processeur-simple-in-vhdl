library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Processor is
    port (
        clk       : in std_logic;
        reset     : in std_logic
    );
end Processor;

architecture Behavioral of Processor is

    -- Component declarations
    component pc
        port (
            pc_id : in std_logic;
            S     : in std_logic_vector(15 downto 0);
            D     : out std_logic_vector(11 downto 0)
        );
    end component;
    
    component control_unit1
        port (
            rslt     : in std_logic;
            clk      : in std_logic;
            reset    : in std_logic;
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
    end component;
    
    component muxA
        port (
            SelA : in std_logic;
            D, Y : in std_logic_vector(11 downto 0);
            L    : out std_logic_vector(11 downto 0)
        );
    end component;
    
    component muxB
        port (
            SelB : in std_logic;
            n    : in std_logic_vector(15 downto 0);
            L    : in std_logic_vector(11 downto 0);
            B    : out std_logic_vector(15 downto 0)
        );
    end component;
    
    component ram
        port (
            addr : in std_logic_vector(2 downto 0);
            RnW  : in std_logic;
            L    : in std_logic_vector(11 downto 0);
            n    : out std_logic_vector(15 downto 0)
        );
    end component;
    
    component Accumulateur
        port (
            S      : in std_logic_vector(15 downto 0);
            A      : out std_logic_vector(15 downto 0);
            acc_id : in std_logic;
            acc_z  : out std_logic;
            acc_15 : out std_logic
        );
    end component;
    
    component ir
        port (
            n      : in std_logic_vector(15 downto 0);
            Y      : out std_logic_vector(15 downto 0);
            ir_id  : in std_logic;
            opcode : out std_logic_vector(3 downto 0)
        );
    end component;

    -- Signals
    signal pc_out   : std_logic_vector(11 downto 0);
    signal pc_in    : std_logic_vector(15 downto 0);
    signal acc_out  : std_logic_vector(15 downto 0);
    signal ram_out  : std_logic_vector(15 downto 0);
    signal ir_out   : std_logic_vector(15 downto 0);
    signal alu_out  : std_logic_vector(15 downto 0);
    signal addr     : std_logic_vector(2 downto 0);
    signal opcode_out : std_logic_vector(3 downto 0);
    signal acc_z_signal : std_logic;
    signal acc_15_signal : std_logic;
    signal acc_id : std_logic;
    signal pc_id : std_logic;
    signal ir_id : std_logic;
    signal alufs : std_logic_vector(3 downto 0);
    signal SelA : std_logic;
    signal SelB : std_logic;
    signal RnW : std_logic;
    signal acc_oe : std_logic;

begin
    -- PC Component
    U1: pc port map (
        pc_id => pc_id,
        S => pc_in,
        D => pc_out
    );

    -- Control Unit
    U2: control_unit1 port map (
        rslt     => '0',  -- Dummy value, you can modify based on your logic
        clk      => clk,
        reset    => reset,
        opcode   => opcode_out,
        acc_z    => acc_z_signal,
        acc_15   => acc_15_signal,
        acc_id   => acc_id,
        pc_id    => pc_id,
        ir_id    => ir_id,
        acc_oe   => acc_oe,
        alufs    => alufs,
        SelA     => SelA,
        SelB     => SelB,
        RnW      => RnW
    );

    -- Mux A
    U3: muxA port map (
        SelA => SelA,
        D => pc_out,
        Y => ram_out(11 downto 0),
        L => pc_in(11 downto 0)
    );

    -- Mux B
    U4: muxB port map (
        SelB => SelB,
        n => ram_out,
        L => pc_out,
        B => alu_out
    );

    -- RAM
    U5: ram port map (
        addr => addr,
        RnW  => RnW,
        L    => pc_in(11 downto 0),
        n    => ram_out
    );

    -- Accumulateur
    U6: Accumulateur port map (
        S => alu_out,
        A => acc_out,
        acc_id => acc_id,
        acc_z => acc_z_signal,
        acc_15 => acc_15_signal
    );

    -- Instruction Register
    U7: ir port map (
        n => ram_out,
        Y => ir_out,
        ir_id => ir_id,
        opcode => opcode_out
    );

end Behavioral;

