library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity TOP_LEVEL is 
    port(
        CLK : in std_logic;
        RESET : in std_logic;
        WE : in std_logic; 
        RW : in std_logic_vector(3 downto 0);
        RA : in std_logic_vector(3 downto 0);
        RB : in std_logic_vector(3 downto 0);
        OP : in std_logic_vector(1 downto 0)

    );
end entity; 


architecture TEST of TOP_LEVEL is 
signal BusA : std_logic_vector(31 downto 0);
signal BusB : std_logic_vector(31 downto 0);
signal BusS : std_logic_vector(31 downto 0);
signal Z : std_logic;
signal N : std_logic;


begin 
G1 : entity work.REG
port map(
    clk => CLK, 
    reset => RESET,
    WE => WE, 
    RW => RW,
    RA => RA,
    RB => RB,
    W=> BusS,
    A => BusA,
    B => BusB

);

D1 : entity work.UAL
port map(
    OP  => OP,
    A   => BusA,
    B   => BusB,
    Z   => Z,   
    N   => N,
    S   => BusS



);
    


end architecture; 



