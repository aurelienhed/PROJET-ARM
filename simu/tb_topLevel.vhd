library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_topLevel is
end entity tb_topLevel;

architecture Behavioral of tb_topLevel is
    component TEST
        port(
            CLK : in  std_logic;
            reset : in  std_logic;
            WE : in  std_logic;
            RW : in  std_logic_vector(3 downto 0);
            RA : in  std_logic_vector(3 downto 0);
            RB : in  std_logic_vector(3 downto 0);
            OP : in std_logic_vector(1 downto 0)

        );
    end component;

    signal CLK : std_logic := '0';
    signal reset : std_logic := '0';
    signal WE : std_logic := '0';
    signal RW : std_logic_vector(3 downto 0) := (others => '0');
    signal RA : std_logic_vector(3 downto 0) := (others => '0');
    signal RB : std_logic_vector(3 downto 0) := (others => '0');
    signal OP : std_logic_vector(1 downto 0) := (others => '0');

begin
    uut: TEST
        port map(
        CLK => CLK,
        reset => reset,
        WE => WE,
        RW => RW,
        RA => RA,
        RB => RB,
        OP => OP
        );

    stimulus: process
    begin
        -- R(1) = R(15)
        A <= x"00000000";
        B <= x"00000000";
        OP <= "00";
        wait for 10 ns;
        assert S = x"00000008" report "KO: 5 + 3 != 8" severity error;
        assert Z = '0' report "KO: zero flag incorrect pour 5 + 3" severity error;
        assert N = '0' report "KO: negative flag incorrect pour 5 + 3" severity error;

        -- Addition à zéro
        A <= x"00000000";
        B <= x"00000000";
        OP <= "00";
        wait for 10 ns;
        assert S = x"00000000" report "KO: 0 + 0 != 0" severity error;
        assert Z = '1' report "KO: zero flag incorrect pour 0 + 0" severity error;

        -- Passage de B
        A <= x"12345678";
        B <= x"ABCDEF01";
        OP <= "01";
        wait for 10 ns;
        assert S = B report "KO: OP=01 doit passer B" severity error;

        -- Soustraction nulle
        A <= x"00000005";
        B <= x"00000005";
        OP <= "10";
        wait for 10 ns;
        assert S = x"00000000" report "KO: 5 - 5 != 0" severity error;
        assert Z = '1' report "KO: zero flag incorrect pour 5 - 5" severity error;
        assert N = '0' report "KO: negative flag incorrect pour 5 - 5" severity error;

        -- Passage de A
        A <= x"CAFEBABE";
        B <= x"00000000";
        OP <= "11";
        wait for 10 ns;
        assert S = A report "KO: OP=11 doit passer A" severity error;

        report "Tous les tests de l'UAL sont passes" severity note;
        wait;
    end process;

end architecture Behavioral;
