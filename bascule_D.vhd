library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bascule_d is
    Port ( 
        CLK, D, PR, CLR : in std_logic_vector(15 downto 0);  
        Q, Qbarre       : out std_logic_vector(15 downto 0)                       
    );
end bascule_d;

architecture behavior of bascule_d is  
    component bascule_jlk is
        Port ( 
            H, J, K, PR, CLR : in std_logic_vector(15 downto 0);  
            Q, Qbarre        : out std_logic_vector(15 downto 0)                       
        );
    end component;

    -- Internal signals for J and K
    signal J_internal, K_internal : std_logic_vector(15 downto 0);
begin  
    -- Derive J and K from D: 
    -- J = D
    -- K = NOT D
    J_internal <= D;
    K_internal <= not D;

    -- Instantiate JK flip-flop
    bascule_D : bascule_jlk 
        port map (
            H       => CLK,
            J       => J_internal,
            K       => K_internal,
            PR      => PR,
            CLR     => CLR,
            Q       => Q,
            Qbarre  => Qbarre
        );

end behavior;
