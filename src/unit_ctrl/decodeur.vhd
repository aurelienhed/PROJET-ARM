library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity decodeur is
port(
    RegPSR : in std_logic_vector(31 downto 0);
    instruction : in std_logic_vector(31 downto 0);
    nPCSel : out std_logic;
    RegWr : out std_logic;
    RegSel : out std_logic;
    AluSrc : out std_logic;
    RegAff : out std_logic;
    AluCtr : out std_logic_vector(1 downto 0);
    MemWr : out std_logic;
    PSREn : out std_logic;
    WrSrc : out std_logic;
    AFF : out std_logic    
);
end entity;


architecture RTL of decodeur is
type enum_instruction is (MOV, ADDi, ADDr, CMP, LDR, STR, BAL, BLT);
signal instruction_courante : enum_instruction; 

begin

process(instruction)

begin 
if instruction(27) = '0' and instruction(26) = '0' then 
    -- ADD logi and arrit
    if instruction(24 downto 21) = "0100" then 
        if instruction(25) = '1' then 
            instruction_courante <= ADDi;
        else 
            instruction_courante <= ADDr;
        end if;
    elsif instruction(24 downto 21) = "1101" then
        instruction_courante <= MOV; 
    elsif instruction(24 downto 21) = "1010" then
        instruction_courante <= CMP;        
    end if;

elsif instruction(27) = '0' and instruction(26) = '1' then
    -- instruction de transfert de donnée
    if instruction(20) = '1' then
        instruction_courante <= LDR;
    else 
        instruction_courante <= STR; 
    end if;        
else
    if instruction(31 downto 28) = "1110" then
        instruction_courante <= BAL;
    else
        instruction_courante <= BLT;
    end if;         
end if;

end process;


process(instruction, instruction_courante)
begin
case instruction_courante is 
    when ADDr =>
        AFF <= '0'; 
        nPCSel <= '0';
        RegWr <= '1';
        AluSrc <= '0';
        AluCtr <= "00" ;
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '0';
        RegSel <= '0';



    when ADDi =>
        AFF <= '0'; 
        nPCSel <= '0';
        RegWr <= '1';
        AluSrc <= '1';
        AluCtr <= "00" ;
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '0';
        RegSel <= '-';



    when CMP =>
        AFF <= '0'; 
        nPCSel <= '0';
        RegWr <= '0';
        AluSrc <= '1';
        AluCtr <= "10";
        PSREn <= '1'; 
        MemWr <= '0'; 
        WrSrc <= '-';
        RegSel <= '-';


    when MOV =>
        AFF <= '0'; 
        nPCSel <= '0';
        RegWr <= '1';
        AluSrc <= '1';
        AluCtr <= "01";
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '-';
        RegSel <= '-';



    when BAL =>
        AFF <= '0'; 
        nPCSel <= '1';
        RegWr <= '0';
        AluSrc <= '-';
        AluCtr <= "--" ;
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '-';
        RegSel <= '-';


    when BLT =>
        AFF <= '0'; 
        nPCSel <= RegPSR(31);
        RegWr <= '0';
        AluSrc <= '-';
        AluCtr <= "--" ;
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '-';
        RegSel <= '-';



    when STR =>
        AFF <= '1'; 
        nPCSel <= '0';
        RegWr <= '0';
        AluSrc <= '1';
        AluCtr <= "00" ;
        PSREn <= '0'; 
        MemWr <= '1'; 
        WrSrc <= '-';
        RegSel <= '1';



    when LDR =>
        AFF <= '0'; 
        nPCSel <= '0';
        RegWr <= '1';
        AluSrc <= '1';
        AluCtr <= "00" ;
        PSREn <= '0'; 
        MemWr <= '0'; 
        WrSrc <= '1';
        RegSel <= '-';



    end case;



end process;


end architecture;