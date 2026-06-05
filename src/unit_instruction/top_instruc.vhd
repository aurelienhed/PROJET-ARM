library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity top_instruc is 
    port(
        CLK : in std_logic;
        RESET : in std_logic;
        Offset : in std_logic_vector(23 downto 0); 
        nPCsel : in std_logic; 
        instructionOut : out std_logic_vector(31 downto 0)     

    );
end entity; 


architecture TEST of top_instruc is 
signal buss32 : std_logic_vector(31 downto 0);
signal PCout : std_logic_vector(31 downto 0);
signal DataIn : std_logic_vector(31 downto 0);
signal S : std_logic_vector(31 downto 0);
signal PCExt: std_logic_vector(31 downto 0);

begin 
M1 : entity work.instruction_memory
port map(
    PC => buss32, 
    Instruction => instructionOut
);


PC1 : entity work.regPC
port map(
    clk => CLK,
    reset => RESET,
    DataIn => PCout,
    DataOut => buss32



);
    
MAJPc : entity work.majPC
port map(
    nPCSel =>nPCSel,
    PCin => buss32,
    PCout => DataIn,
    PCExt => S

);
ext : entity work.ext24to32
port map(
    Offset => Offset,
    S => PCExt




);


end architecture; 



