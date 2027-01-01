library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity tb_adder_8bit is


end tb_adder_8bit;

	
architecture behaviour of tb_adder_8bit is
	signal tb_A: unsigned(7 downto 0);
	signal tb_B: unsigned(7 downto 0);
	signal tb_C: unsigned(8 downto 0);
	
begin

    -- Instancia del sumador
    uut: entity work.adder_8bit
        port map (
            A => tb_A,
            B => tb_B,
            C => tb_C
        );

    -- Proceso de estimulos
    process
    begin

        -- Prueba 1: 2 + 3 = 5
        tb_A <= to_unsigned(2, 8);
        tb_B <= to_unsigned(3, 8);

        wait for 10 ns;

        assert tb_C = to_unsigned(5, 9)
            report "ERROR: 2 + 3"
            severity error;


        -- Prueba 2: 100 + 50 = 150
        tb_A <= to_unsigned(100, 8);
        tb_B <= to_unsigned(50, 8);

        wait for 10 ns;

        assert tb_C = to_unsigned(150, 9)
            report "ERROR: 100 + 50"
            severity error;


        -- Prueba 3: 255 + 1 = 256
        tb_A <= to_unsigned(255, 8);
        tb_B <= to_unsigned(1, 8);

        wait for 10 ns;

        assert tb_C = to_unsigned(256, 9)
            report "ERROR: 255 + 1"
            severity error;


        -- Prueba 4: 255 + 255 = 510
        tb_A <= to_unsigned(255, 8);
        tb_B <= to_unsigned(255, 8);

        wait for 10 ns;

        assert tb_C = to_unsigned(510, 9)
            report "ERROR: 255 + 255"
            severity error;


        -- Todas las pruebas completadas
        report "Testbench completado correctamente"
            severity note;

        wait;

    end process;

end behaviour;
	