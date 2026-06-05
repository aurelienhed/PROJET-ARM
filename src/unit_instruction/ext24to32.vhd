library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity ext24to32 is 
    port(

        Offset : in std_logic_vector(23 downto 0);
        S : out std_logic_vector(31 downto 0)
        


    );
end entity; 


architecture Behaviorial of ext24to32 is 
begin 
    S <= std_logic_vector(resize(signed(Offset), 32));
end architecture; 