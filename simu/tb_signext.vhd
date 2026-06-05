-- =============================================================
-- Testbench pour un module d'extension de bits (extension de signe)
-- Prend un bus d'entree de N bits et sort une sortie sur 32 bits.
-- =============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;  -- Necessaire pour to_unsigned si utilise

entity tb_signext is
end tb_signext;

architecture Behavioral of tb_signext is
    -- *********************************************************
    -- CONFIGURATION : Modifiez cette constante pour tester differentes tailles de bus
    -- *********************************************************
    constant N : integer := 8;  -- Taille du bus d'entree (par exemple, 8, 16, 32)

    -- Declaration des signaux
    signal A : std_logic_vector(N-1 downto 0);
    signal S : std_logic_vector(31 downto 0);

    -- *********************************************************
    -- Nom du module DUT (Device Under Test)
    -- *********************************************************
    constant DUT_NAME : string := "SIGNEXT";

begin  -- Architecture

    -- *********************************************************
    -- Instanciation du DUT (Device Under Test)
    -- *********************************************************
    dut: entity work.SIGNEXT
        generic map (
            N => N
        )
        port map (
            A => A,
            S => S
        );

    -- *********************************************************
    -- Processus de stimulus : Genere des cas de test et verifie les resultats
    -- *********************************************************
    stimulus_process: process
    begin
        -- Affichage d'en-tete
        report "Debut du testbench pour " & DUT_NAME & " (N=" & integer'image(N) & ")" severity note;

        -- =======================================================
        -- TEST 1 : Entree zero (tous les bits a 0)
        -- =======================================================
        A <= (others => '0');
        wait for 10 ns;
        assert S = x"00000000"
            report "TEST 1 ECHOUE : Entree zero -> Sortie non nulle" severity error;
        report "TEST 1 PASSE : Entree zero";

        -- =======================================================
        -- TEST 2 : Entree positive maximale (MSB=0)
        -- Pour N=8 : 01111111 (127 en decimal)
        -- =======================================================
        A <= std_logic_vector(to_unsigned(127, N));  -- 01111111 pour N=8
        wait for 10 ns;
        assert S = x"0000007F"
            report "TEST 2 ECHOUE : Entree positive maximale" severity error;
        report "TEST 2 PASSE : Entree positive maximale";

        -- =======================================================
        -- TEST 3 : Entree negative minimale (MSB=1)
        -- Pour N=8 : 10000000 (-128 en complement a deux)
        -- =======================================================
        A <= std_logic_vector(to_unsigned(128, N));  -- 10000000 pour N=8 (128 en non signe = -128 en signe)
        wait for 10 ns;
        assert S = x"FFFFFF80"
            report "TEST 3 ECHOUE : Entree negative minimale" severity error;
        report "TEST 3 PASSE : Entree negative minimale";

        -- =======================================================
        -- TEST 4 : Valeur intermediaire negative
        -- Pour N=8 : 11001000 (-56 en complement a deux)
        -- =======================================================
        A <= std_logic_vector(to_unsigned(200, N));  -- 11001000 pour N=8 (200 en non signe = -56 en signe)
        wait for 10 ns;
        assert S = x"FFFFFFC8"
            report "TEST 4 ECHOUE : Valeur intermediaire negative" severity error;
        report "TEST 4 PASSE : Valeur intermediaire negative";

        -- =======================================================
        -- TEST 5 : Valeur intermediaire positive
        -- Pour N=8 : 01000000 (64 en decimal)
        -- =======================================================
        A <= std_logic_vector(to_unsigned(64, N));   -- 01000000 pour N=8
        wait for 10 ns;
        assert S = x"00000040"
            report "TEST 5 ECHOUE : Valeur intermediaire positive" severity error;
        report "TEST 5 PASSE : Valeur intermediaire positive";

        -- =======================================================
        -- TEST 6 : Toutes les entrees a 1 (valeur minimale pour les nombres signes)
        -- Pour N=8 : 11111111 (-1 en complement a deux)
        -- =======================================================
        A <= (others => '1');
        wait for 10 ns;
        assert S = x"FFFFFFFF"
            report "TEST 6 ECHOUE : Toutes les entrees a 1" severity error;
        report "TEST 6 PASSE : Toutes les entrees a 1";

        -- =======================================================
        -- TEST 7 : Cas limite (N=1)
        -- Si N=1, tester '0' et '1'
        -- =======================================================
        if N = 1 then
            A <= (others => '0');
            wait for 10 ns;
            assert S = x"00000000"
                report "TEST 7a ECHOUE : N=1, entree=0" severity error;
            report "TEST 7a PASSE : N=1, entree=0";

            A <= (others => '1');
            wait for 10 ns;
            assert S = x"FFFFFFFF"
                report "TEST 7b ECHOUE : N=1, entree=1" severity error;
            report "TEST 7b PASSE : N=1, entree=1";
        end if;

        -- =======================================================
        -- TEST 8 : Entree maximale pour N=16
        -- Pour N=16 : 0111111111111111 (32767 en decimal)
        -- =======================================================
        if N = 16 then
            A <= std_logic_vector(to_unsigned(32767, N));
            wait for 10 ns;
            assert S = x"00007FFF"
                report "TEST 8 ECHOUE : Entree positive maximale (N=16)" severity error;
            report "TEST 8 PASSE : Entree positive maximale (N=16)";
        end if;

        -- =======================================================
        -- Fin des tests
        -- =======================================================
        report "Tous les tests termines pour " & DUT_NAME severity note;
        wait;  -- Termine le processus
    end process;

end Behavioral;
