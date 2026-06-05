library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all;


entity tb_banc_de_registres is
end entity tb_banc_de_registres;

architecture Behavioral of tb_banc_de_registres is
    -- Composant à tester
    component REG
        port (
            clk     : in  std_logic;
            reset   : in  std_logic;
            RA      : in  std_logic_vector(3 downto 0);
            RB      : in  std_logic_vector(3 downto 0);
            RW      : in  std_logic_vector(3 downto 0);
            WE      : in  std_logic;
            W       : in  std_logic_vector(31 downto 0);
            A       : out std_logic_vector(31 downto 0);
            B       : out std_logic_vector(31 downto 0)
        );
    end component;

    -- Signaux de test
    signal clk     : std_logic := '0';
    signal reset   : std_logic := '0';
    signal RA      : std_logic_vector(3 downto 0) := "0000";
    signal RB      : std_logic_vector(3 downto 0) := "0000";
    signal RW      : std_logic_vector(3 downto 0) := "0000";
    signal WE      : std_logic := '0';
    signal W       : std_logic_vector(31 downto 0) := x"00000000";
    signal A, B    : std_logic_vector(31 downto 0);

    -- Constantes pour la simulation
    constant CLK_PERIOD : time := 10 ns;

begin
    -- Instanciation du composant
    uut: REG
        port map (
            clk     => clk,
            reset   => reset,
            RA      => RA,
            RB      => RB,
            RW      => RW,
            WE      => WE,
            W       => W,
            A       => A,
            B       => B
        );

    -- Génération de l'horloge
    clk <= not clk after CLK_PERIOD / 2;

    -- Process de test
    process
    begin
        -- Initialisation et reset
        reset <= '1';
        wait for 20 ns;
        reset <= '0';
        wait for CLK_PERIOD;

        -- Test 1 : Vérification de l'initialisation après reset
        -- Registre 15 doit être à 0x00000030, les autres à 0
        for i in 0 to 15 loop
            RA <= std_logic_vector(to_unsigned(i, 4));
            RB <= std_logic_vector(to_unsigned((i+1) mod 16, 4));
            wait for CLK_PERIOD;
            if i = 15 then
                assert A = x"00000030" report "Erreur : R15 non initialisé correctement" severity error;
            else
                assert A = x"00000000" report "Erreur : Registre " & integer'image(i) & " non initialisé à 0" severity error;
            end if;
            if (i+1) mod 16 = 15 then
                assert B = x"00000030" report "Erreur : R15 non initialisé correctement via RB" severity error;
            else
                assert B = x"00000000" report "Erreur : Registre " & integer'image((i+1) mod 16) & " non initialisé à 0" severity error;
            end if;
        end loop;

        -- Test 2 : Écriture et lecture dans différents registres
        -- Écrire dans R0
        RW <= "0000";
        W <= x"12345678";
        WE <= '1';
        wait for CLK_PERIOD;
        WE <= '0';
        RA <= "0000";
        wait for CLK_PERIOD;
        assert A = x"12345678" report "Erreur : Ecriture dans R0 échouée" severity error;

        -- Écrire dans R5
        RW <= "0101";
        W <= x"ABCDEF01";
        WE <= '1';
        wait for CLK_PERIOD;
        WE <= '0';
        RA <= "0101";
        wait for CLK_PERIOD;
        assert A = x"ABCDEF01" report "Erreur : Ecriture dans R5 échouée" severity error;

        -- Test 3 : Lecture simultanée A et B
        RA <= "0000";  -- R0 = 0x12345678
        RB <= "0101";  -- R5 = 0xABCDEF01
        wait for CLK_PERIOD;
        assert A = x"12345678" report "Erreur : Lecture A incorrecte" severity error;
        assert B = x"ABCDEF01" report "Erreur : Lecture B incorrecte" severity error;

        -- Test 4 : Réécriture d'un registre
        RW <= "0000";
        W <= x"FFFFFFFF";
        WE <= '1';
        wait for CLK_PERIOD;
        WE <= '0';
        RA <= "0000";
        wait for CLK_PERIOD;
        assert A = x"FFFFFFFF" report "Erreur : Réécriture dans R0 échouée" severity error;

        -- Test 5 : Vérification que les autres registres ne sont pas affectés
        RA <= "0001";  -- R1 devrait être 0
        wait for CLK_PERIOD;
        assert A = x"00000000" report "Erreur : Registre non affecté modifié" severity error;

        -- Test 6 : Reset pendant l'opération
        reset <= '1';
        wait for CLK_PERIOD;
        reset <= '0';
        wait for CLK_PERIOD;
        RA <= "0000";
        RB <= "1111";
        wait for CLK_PERIOD;
        assert A = x"00000000" report "Erreur : Reset n'a pas remis R0 à 0" severity error;
        assert B = x"00000030" report "Erreur : Reset n'a pas remis R15 à 0x30" severity error;

        -- Fin de la simulation
        report "Tous les tests passés avec succès" severity note;
        wait;
    end process;

end architecture Behavioral;
