library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity simple_connect is
end simple_connect;

architecture Structural of simple_connect is

    -- Component declarations
    component pc
        port (
            pc_id : in std_logic;
            S     : in std_logic_vector(15 downto 0);
            D     : out std_logic_vector(11 downto 0)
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

    component muxA
        port (
            SelA : in std_logic;
            D    : in std_logic_vector(11 downto 0);
            Y    : in std_logic_vector(11 downto 0);
            L    : out std_logic_vector(11 downto 0)
        );
    end component;

    component ram
        port (
            Data    : inout std_logic_vector(15 downto 0);
            Address : in std_logic_vector(11 downto 0);
            RnW     : in std_logic
        );
    end component;


    component ual 
    Port ( 
        A, B    : in std_logic_vector(15 downto 0);  
        S       : out std_logic_vector(15 downto 0); 
        alufs   : in std_logic_vector(3 downto 0)  -- <-- This was missing a semicolon before
    );
   end component;

   component muxB 
    port(
        SelB : in std_logic;
        n : in std_logic_vector(15 downto 0);
        L : in std_logic_vector(11 downto 0);
        B    : out std_logic_vector(15 downto 0)
    );
    end component;


    component Accumulateur 
    Port ( 
           S  : in std_logic_vector(15 downto 0):= (others => '0');  
           A : out std_logic_vector(15 downto 0):= (others => '0'); 
           acc_id   : in std_logic;  
           acc_z    : out std_logic;                       
           acc_15   : out std_logic                        
           );
    end component;


    component tri_state_buffer 
    port(
        D      : in  std_logic_vector(15 downto 0);  -- input signal
        acc_oe : in  std_logic;                      -- output enable
        Y      : out std_logic_vector(15 downto 0)   -- output
    );
    end component;


   component control_unit2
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
   end component;



    -- Signals to connect components
signal clk_sig   : std_logic;
signal reset_sig   : std_logic;
signal pc_id_sig   : std_logic;
signal ir_id_sig   : std_logic;
signal acc_oe_sig   : std_logic;
signal acc_id_sig   : std_logic;
signal acc_z_sig   : std_logic;
signal acc_15_sig   : std_logic;
signal SelA_sig    : std_logic;
signal SelB_sig    : std_logic;
signal RnW_sig     : std_logic;
signal S_sig       : std_logic_vector(15 downto 0);
signal D_pc_sig    : std_logic_vector(11 downto 0);
signal Y_ir_sig    : std_logic_vector(11 downto 0);
signal L_mux_sig   : std_logic_vector(11 downto 0);
signal data_bus    : std_logic_vector(15 downto 0);
signal A_sig    : std_logic_vector(15 downto 0);
signal B_sig    : std_logic_vector(15 downto 0);
signal opcode_sig  : std_logic_vector(3 downto 0);
signal alufs_sig  : std_logic_vector(3 downto 0);

begin

    -- PC instance
    PC_inst: pc port map (
        pc_id => pc_id_sig,
        S     => S_sig,
        D     => D_pc_sig
    );

    -- IR instance
    IR_inst: ir port map (
        n      => data_bus,
        Y      => Y_ir_sig,
        ir_id  => ir_id_sig,
        opcode => opcode_sig
    );

    -- MuxA instance
    MUXA_inst: muxA port map (
        SelA => SelA_sig,
        D    => D_pc_sig,   -- PC output
        Y    => Y_ir_sig,   -- IR output
        L    => L_mux_sig
    );

    -- RAM instance
    RAM_inst: ram port map (
        Data    => data_bus,
        Address => L_mux_sig,  -- IR output as address
        RnW     => RnW_sig
    );

     -- UAL instance
    UAL_inst: ual port map (
        A => A_sig,
        B     => B_sig,
        alufs => alufs_sig,
        S     => S_sig
    );

     -- MUXB instance
     MUXB_inst: muxB port map (
        selB => SelB_sig,
        n     => data_bus,
        L    => L_mux_sig,
        B     => B_sig
    );


    -- ACC instance
     ACC_inst: Accumulateur port map (
        S => S_sig,
        A     => A_sig,
        acc_id    => acc_id_sig,
        acc_z     => acc_z_sig,
        acc_15    => acc_15_sig
    );

        -- Buffer instance
    Buffer_inst: tri_state_buffer port map (
        acc_oe => acc_oe_sig,
        Y     => data_bus,
        D     => A_sig
    );

        -- unit instance
     UNIT_inst: control_unit2 port map (
        reset    => reset_sig,
        clk     => clk_sig,
        opcode  => opcode_sig,
        acc_z   => acc_z_sig,
        acc_15  => acc_15_sig,

        acc_id  => acc_id_sig,
        pc_id   => pc_id_sig,
        ir_id   => ir_id_sig,
        acc_oe  => acc_oe_sig,
        alufs   => alufs_sig,
        SelA    => SelA_sig,
        SelB    => SelB_sig,
        RnW     => RnW_sig
    );

end Structural;

