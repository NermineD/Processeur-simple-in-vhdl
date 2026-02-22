library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Processor is
    port (
        clk   : in std_logic;
        reset : in std_logic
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
            D    : in std_logic_vector(11 downto 0);
            Y    : in std_logic_vector(11 downto 0);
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

    -- Signal declarations with consistent naming
    signal pc_id    : std_logic;
    signal pc_S     : std_logic_vector(15 downto 0);
    signal pc_D     : std_logic_vector(11 downto 0);

    signal acc_z    : std_logic;
    signal acc_15   : std_logic;
    signal acc_id   : std_logic;
    signal acc_S    : std_logic_vector(15 downto 0);
    signal acc_A    : std_logic_vector(15 downto 0);

    signal ir_id    : std_logic;
    signal ir_n     : std_logic_vector(15 downto 0);
    signal ir_Y     : std_logic_vector(15 downto 0);
    signal ir_opcode: std_logic_vector(3 downto 0);

    signal muxA_SelA : std_logic;
    signal muxA_D    : std_logic_vector(11 downto 0);
    signal muxA_Y    : std_logic_vector(11 downto 0);
    signal muxA_L    : std_logic_vector(11 downto 0);

    signal muxB_SelB : std_logic;
    signal muxB_n    : std_logic_vector(15 downto 0);
    signal muxB_L    : std_logic_vector(11 downto 0);
    signal muxB_B    : std_logic_vector(15 downto 0);

    signal ram_addr : std_logic_vector(2 downto 0);
    signal ram_RnW  : std_logic;
    signal ram_L    : std_logic_vector(11 downto 0);
    signal ram_n    : std_logic_vector(15 downto 0);

    signal ctrl_alufs : std_logic_vector(3 downto 0);
    signal acc_oe     : std_logic;

begin

    -- PC
    U1: pc port map (
        pc_id => pc_id,
        S     => pc_S,
        D     => pc_D
    );

    -- Control Unit
    U2: control_unit1 port map (
        rslt     => '0',  -- Dummy value
        clk      => clk,
        reset    => reset,
        opcode   => ir_opcode,
        acc_z    => acc_z,
        acc_15   => acc_15,
        acc_id   => acc_id,
        pc_id    => pc_id,
        ir_id    => ir_id,
        acc_oe   => acc_oe,
        alufs    => ctrl_alufs,
        SelA     => muxA_SelA,
        SelB     => muxB_SelB,
        RnW      => ram_RnW
    );

    -- MuxA
    U3: muxA port map (
        SelA => muxA_SelA,
        D    => pc_D,
        Y    => ram_n(11 downto 0),
        L    => muxA_L
    );

    -- MuxB
    U4: muxB port map (
        SelB => muxB_SelB,
        n    => ram_n,
        L    => pc_D,
        B    => acc_S
    );

    -- RAM
    ram_addr <= pc_D(2 downto 0); -- since addr is 3 bits

    U5: ram port map (
        addr => ram_addr,
        RnW  => ram_RnW,
        L    => muxA_L,
        n    => ram_n
    );

    -- Accumulateur
    U6: Accumulateur port map (
        S      => acc_S,
        A      => acc_A,
        acc_id => acc_id,
        acc_z  => acc_z,
        acc_15 => acc_15
    );

    -- Instruction Register
    U7: ir port map (
        n      => ram_n,
        Y      => ir_Y,
        ir_id  => ir_id,
        opcode => ir_opcode
    );

    -- Connect PC input from muxA
    pc_S <= (others => '0');
    pc_S(11 downto 0) <= muxA_L;

end Behavioral;

