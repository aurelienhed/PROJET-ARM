library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity TOP_LEVEL is 
    generic (N : integer := 8);
    port(
        Clk : in std_logic; 
        reset : in std_logic; 
        RegWr : in std_logic; 
        RW : in std_logic_vector(3 downto 0); 
        RA : in std_logic_vector(3 downto 0);
        RB : in std_logic_vector(3 downto 0);
        ALUSrc : in std_logic;
        ALUCtrOP :in std_logic_vector(1 downto 0);
        MemWr : in std_logic;
        MemtoReg :in std_logic;
        Immediat : in std_logic_vector(N-1 downto 0)







    );
end entity; 


architecture TEST of TOP_LEVEL is 
signal ALUout : std_logic_vector(31 downto 0);
signal BusA : std_logic_vector(31 downto 0);
signal BusW : std_logic_vector(31 downto 0);
signal BusB : std_logic_vector(31 downto 0);
signal muxToAlu : std_logic_vector(31 downto 0); 
signal extToMux : std_logic_vector(31 downto 0);
signal memToMux : std_logic_vector(31 downto 0);


begin 
MUX1 : entity work.MUX2to1
port map(
    COM => MemtoReg, 
    A => ALUout, 
    B => memToMux, 
    S =>BusW    

);

MUX2 : entity work.MUX2to1
port map(
    COM => ALUSrc, 
    A => BusB,
    B => extToMux,
    S => muxToAlu

);

A1 : entity work.UAL 
port map(
    OP => ALUCtrOP,  
    A => BusA, 
    B => muxToAlu,
    Z => open, -- à changer
    N => open,
    S  => open

); 

EXT : entity work.SIGNEXT 
generic map(N => 8)
port map(
    A => Immediat, 
    S => extToMux

);


MEM1 : entity work.memory
port map(

    clk =>Clk,
    reset =>reset, 
    DATAIN => BusB, 
    DATAOUT => memToMux, 
    addr   => ALUout(5 downto 0),
    WrEn  => MemWr


);

MEM2 : entity work.REG 
port map(
    clk => Clk,
    reset =>  reset,  
    W => BusW, 
    RA => Ra,
    RB  => RB, 
    RW  => RW,
    WE => RegWr,
    A  => BusA, 
    B => BusB

);

end architecture;