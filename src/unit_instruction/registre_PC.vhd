library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity regPC is 
    port(

    clk : in std_logic; 
    reset : in std_logic; 
    DataIn : in std_logic_vector(31 downto 0);
    DataOut : out std_logic_vector(31 downto 0)

    );
end entity; 


architecture Behaviorial of regPC is 
begin 
process(clk, reset)
begin
    if reset = '1' then 
    DataOut <= (others => '0');


    elsif rising_edge(clk) then 
        DataOut <= DataIn; 

    end if; 



    
end process;
end architecture; 
