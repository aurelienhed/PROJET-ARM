library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity regPSR is
port(
    clk : in std_logic;
    reset : in std_logic; 
    we : in std_logic; 
    N : in std_logic;
    Z : in std_logic;
    DataIn : in std_logic_vector(31 downto 0); 
    DataOut : out std_logic_vector(31 downto 0)
    
    
);
end entity;


architecture RTL of regPSR is
signal Data : std_logic_vector(31 downto 0) := (others => '0');    
begin
process(clk, reset) 
begin
    
    if reset = '1' then
        Data<= (others => '0');

    elsif rising_edge(clk) then
        if we = '1' then
            Data<= DataIn;
            Data(31) <= N;
            Data(30) <= Z;
        end if; 

    end if;
    DataOut <= Data;        
end process;

end architecture;