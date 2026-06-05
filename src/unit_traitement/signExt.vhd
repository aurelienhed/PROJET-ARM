library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity SIGNEXT is 
    generic (N : integer:=8);
    port(

        A : in std_logic_vector(N-1 downto 0);
        S : out std_logic_vector(31 downto 0)
        


    );
end entity; 


architecture Behaviorial of SIGNEXT is 
begin 
    S <= std_logic_vector(resize(signed(A), 32));
end architecture; 