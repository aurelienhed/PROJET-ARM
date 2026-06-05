library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity memory is 
    
    port(
        clk : in std_logic;
        reset : in std_logic; 
        DATAIN : in std_logic_vector(31 downto 0);  -- ecriture 
        DATAOUT : out std_logic_vector(31 downto 0); -- lecture
        addr    : inout std_logic_vector(5 downto 0); --adresse en lecture et ecriture
        WrEn : in std_logic
        

    );
end entity; 


architecture Behaviorial of memory is 

    -- Déclaration du type mémoire : 64 mots de 32 bits
    type mem_type is array(0 to 63) of STD_LOGIC_VECTOR(31 downto 0);
    signal memory : mem_type;







begin
    DATAOUT <= memory(to_integer(unsigned(addr)));




    


process(clk, reset)
begin

if reset = '1' then 
    memory <= (others =>(others => '0'));


elsif rising_edge(clk) then

    if WrEn = '1' then 
        memory(to_integer(unsigned(addr))) <= DATAIN;        

    end if;
    
end if;    


end process;
end architecture; 