library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity majPC is 
    port(
        nPCSel : in std_logic;
        PCin : in std_logic_vector(31 downto 0);
        PCout : out std_logic_vector(31 downto 0);
        PCExt : in std_logic_vector(31 downto 0)
    );
end entity; 


architecture TEST of majPC is 

signal operation1 : std_logic_vector(31 downto 0);
signal operation2 : std_logic_vector(31 downto 0);


begin 
operation1 <= Std_logic_vector(unsigned(PCin)+1);
operation2 <= Std_logic_vector(unsigned(PCin)+1 + unsigned(PCExt));


MUX1 : entity work.MUX2to1
port map(
    COM => nPCSel, 
    A => operation1,
    B => operation2,
    S =>PCout  

);


end architecture; 



