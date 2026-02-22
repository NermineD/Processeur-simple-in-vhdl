library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity bascule_jlk is
    Port ( 
        H, J, K, PR, CLR : in std_logic_vector(15 downto 0);  
        Q, Qbarre        : out std_logic_vector(15 downto 0)                       
    );
end bascule_jlk;

architecture behavior of bascule_jlk is
    component nandgate
        port (
            A : in std_logic;
            B : in std_logic;
            C : in std_logic;
            S : out std_logic
        );
    end component;

    signal Z, Y : std_logic_vector(15 downto 0);
    signal Q_internal, Qbarre_internal : std_logic_vector(15 downto 0);
begin

    gen_nand_flipflop : for i in 0 to 15 generate
        nand1 : nandgate port map(A => J(i), B => H(i), C => Qbarre_internal(i), S => Z(i));
        nand2 : nandgate port map(A => Q_internal(i), B => H(i), C => K(i), S => Y(i));
        nand3 : nandgate port map(A => PR(i), B => Z(i), C => Qbarre_internal(i), S => Q_internal(i));
        nand4 : nandgate port map(A => Q_internal(i), B => Y(i), C => CLR(i), S => Qbarre_internal(i));
    end generate;

    -- Output assignments
    Q       <= Q_internal;
    Qbarre  <= Qbarre_internal;

end behavior;

