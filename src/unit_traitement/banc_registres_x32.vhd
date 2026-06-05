library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity REG is 
    port(
        clk : in std_logic;
        reset: in std_logic; 
        W : in std_logic_vector(31 downto 0);
        RA : in STD_LOGIC_VECTOR(3 downto 0); 
        RB : in STD_LOGIC_VECTOR(3 downto 0); 
        RW : in STD_LOGIC_VECTOR(3 downto 0); 
        WE : in std_logic; 
        A : out std_logic_vector(31 downto 0); 
        B : out STD_LOGIC_VECTOR(31 downto 0)
    );
end entity; 


architecture V1 of REG is 

-- Déclaration Type Tableau Mémoire
type table is array(15 downto 0) of std_logic_vector(31 downto 0); 

-- Fonction d'Initialisation du Banc de Registres
function init_banc return table is
variable result : table; 
begin 
    for i in 14 downto 0 loop
        result(i) := (others=> '0');
    end loop;
        result(15) := x"00000030"; 
        return result;    
end init_banc;

signal Banc : table := init_banc;

begin
    A <= Banc(to_integer(unsigned(RA)));
    B <= Banc(to_integer(unsigned(RB)));

    process(clk, reset)
    begin
    if reset = '1' then
        Banc <= init_banc; -- ne pas réunitialisé A et B car ils sont assigné en concurrent

    elsif rising_edge(clk) then 
        if WE = '1' then 
            Banc(to_integer(unsigned(RW))) <= W;
        
        end if;
    end if;
    end process;


end architecture; 


