library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity UAL is 
    port(

    OP : in std_logic_vector(1 downto 0); 
    A : in std_logic_vector(31 downto 0);
    B : in std_logic_vector(31 downto 0); 
    Z : out std_logic; 
    N : out std_logic;
    S : out std_logic_vector(31 downto 0)
    );
end entity; 


architecture A1 of UAL is 
begin 


    process(OP, A, B)
    begin
    case OP is 
        when "00" =>
            if (unsigned(A) + unsigned(B)) =  0 then
                S <= Std_logic_vector(unsigned(A) + unsigned(B));
                Z <= '1';
                N <= '0';
            elsif (unsigned(A) + unsigned(B)) < 0 then
                S <= Std_logic_vector(unsigned(A) + unsigned(B));
                Z <= '0';
                N <= '1';
            else 
                S <= Std_logic_vector(unsigned(A) + unsigned(B));
                Z <= '0';
                N <= '0';           
            end if;
            
        when "01" =>
            S <= B;

        when "10" =>
            if (unsigned(A) - unsigned(B)) =  0 then
                S <= Std_logic_vector(unsigned(A) - unsigned(B));
                Z <= '1';
                N <= '0';
            elsif (unsigned(A) - unsigned(B)) < 0 then
                S <= Std_logic_vector(unsigned(A) - unsigned(B));
                Z <= '0';
                N <= '1';
            else 
                S <= Std_logic_vector(unsigned(A) - unsigned(B));
                Z <= '0';
                N <= '0';           
            end if;
            

        when "11" =>
            S <= A;
        
        when others =>
            S <= (others=> '-');
    
    end case; 

end process;
end architecture; 



