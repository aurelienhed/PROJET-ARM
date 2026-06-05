library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;

entity tb_ual is
end entity tb_ual;

architecture Behavioral of tb_ual is
    component UAL
        port(
            OP : in  std_logic_vector(1 downto 0);
            A  : in  std_logic_vector(31 downto 0);
            B  : in  std_logic_vector(31 downto 0);
            Z  : out std_logic;
            N  : out std_logic;
            S  : out std_logic_vector(31 downto 0)
        );
    end component;

    signal OP : std_logic_vector(1 downto 0) := "00";
    signal A  : std_logic_vector(31 downto 0) := (others => '0');
    signal B  : std_logic_vector(31 downto 0) := (others => '0');
    signal Z  : std_logic := '0';
    signal N  : std_logic := '0';
    signal S  : std_logic_vector(31 downto 0);

begin
    uut: UAL
        port map(
            OP => OP,
            A  => A,
            B  => B,
            Z  => Z,
            N  => N,
            S  => S
        );

    stimulus: process
    begin
        -- Addition normale
        A <= x"00000005";
        B <= x"00000003";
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
