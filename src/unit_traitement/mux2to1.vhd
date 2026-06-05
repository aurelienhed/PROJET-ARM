library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity MUX2to1 is 
    generic (N : integer:=8);
    port(
        COM : in std_logic;
        A, B : in std_logic_vector(N-1 downto 0);
        S : out std_logic_vector(N-1 downto 0)

    );
end entity; 


architecture Behaviorial of MUX2to1 is 
begin 
process(A, B, COM)
begin

    if COM = '0' then
        S <= A;
    
    else 
        S <=B;

    end if;
    
end process;
end architecture; 



