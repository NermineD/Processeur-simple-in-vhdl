library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity Processor1 is
    port (
        clk   : in std_logic;
        reset : in std_logic
    );
end Processor1;

architecture Behavioral of Processor1 is

    -- Component declarations
    component pc
        port (
            pc_id : in std_logic;
            S     : in std_logic_vector(15 downto 0);
            D     : out std_logic_vector(11 downto 0)
        );
    end component;

    component control_unit2
        port (
            reset   : in  std_logic;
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
            Data    : inout std_logic_vector(15 downto 0);  
            Address : in std_logic_vector(11 downto 0);     
            RnW     : in std_logic 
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
            Y      : out std_logic_vector(11 downto 0);
            ir_id  : in std_logic;
            opcode : out std_logic_vector(3 downto 0)
        );
    end component;

    component UAL
        port (
            A     : in std_logic_vector(15 downto 0);
            B     : in std_logic_vector(15 downto 0);
            S     : out std_logic_vector(15 downto 0);
            alufs : in std_logic_vector(3 downto 0)
        );
    end component;

    component tri_state_buffer
        port(
            D      : in  std_logic_vector(15 downto 0);  
            acc_oe : in  std_logic;                      
            Y      : out std_logic_vector(15 downto 0)   
        );
    end component;

    -- Signals to connect components
    signal pc_id    : std_logic;
    signal S        : std_logic_vector(15 downto 0);
    signal D        : std_logic_vector(11 downto 0);
    signal acc_id   : std_logic;
    signal acc_z    : std_logic;
    signal acc_15   : std_logic;
    signal A        : std_logic_vector(15 downto 0);
    signal ir_id    : std_logic;
    signal opcode   : std_logic_vector(3 downto 0);
    signal SelA     : std_logic;
    signal SelB     : std_logic;
    signal L        : std_logic_vector(11 downto 0);
    signal B        : std_logic_vector(15 downto 0);
    signal n        : std_logic_vector(15 downto 0);
    signal RnW      : std_logic;
    signal alufs    : std_logic_vector(3 downto 0);
    signal acc_oe   : std_logic;
    signal data_bus : std_logic_vector(15 downto 0); 

begin

    -- Control Unit (FSM)
    CU_inst : control_unit2 port map (
        reset   => reset,
        clk     => clk,
        opcode  => opcode,
        acc_z   => acc_z,
        acc_15  => acc_15,
        acc_id  => acc_id,
        pc_id   => pc_id,
        ir_id   => ir_id,
        acc_oe  => acc_oe,
        alufs   => alufs,
        SelA    => SelA,
        SelB    => SelB,
        RnW     => RnW
    );

    -- PC
    PC_inst: pc port map (
        pc_id => pc_id,
        S     => S,
        D     => D
    );

    -- MuxA
    MUXA_inst: muxA port map (
        SelA => SelA,
        D    => D,
        Y    => L(11 downto 0),  -- temporary connection
        L    => L
    );

    -- MuxB
    MUXB_inst: muxB port map (
        SelB => SelB,
        n    => n,
        L    => L,
        B    => S
    );

    -- RAM
    RAM_inst: ram port map (
        Data    => data_bus,
        Address => D,
        RnW     => RnW
    );

    -- Accumulator
    ACC_inst: Accumulateur port map (
        S      => S,
        A      => A,
        acc_id => acc_id,
        acc_z  => acc_z,
        acc_15 => acc_15
    );

    -- IR
    IR_inst: ir port map (
        n      => n,
        Y      => L(11 downto 0),  -- connect to L temporarily
        ir_id  => ir_id,
        opcode => opcode
    );

    -- ALU
    ALU_inst: UAL port map (
        A     => A,
        B     => B,
        S     => S,
        alufs => alufs
    );

    -- Tri-state buffer
    TRI_inst: tri_state_buffer port map (
        D      => A,
        acc_oe => acc_oe,
        Y      => data_bus
    );

end Behavioral;

