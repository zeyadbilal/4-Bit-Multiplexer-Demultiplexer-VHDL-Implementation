-- ============================================================
-- Testbench : TB_MUX_DEMUX_SYSTEM
-- Purpose   : Verify complete MUX -> DEMUX system
-- ============================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TB_MUX_DEMUX_SYSTEM is
end entity;

architecture Behavioral of TB_MUX_DEMUX_SYSTEM is

    -- Inputs
    signal DATA_A : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_B : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_C : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_D : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');

    signal SEL_MUX   : STD_LOGIC_VECTOR(1 downto 0) := "00";
    signal SEL_DEMUX : STD_LOGIC_VECTOR(1 downto 0) := "00";

    signal EN_MUX    : STD_LOGIC := '0';
    signal EN_DEMUX  : STD_LOGIC := '0';

    -- Outputs
    signal Y0 : STD_LOGIC_VECTOR(3 downto 0);
    signal Y1 : STD_LOGIC_VECTOR(3 downto 0);
    signal Y2 : STD_LOGIC_VECTOR(3 downto 0);
    signal Y3 : STD_LOGIC_VECTOR(3 downto 0);

begin

    -- Unit Under Test
    UUT : entity work.MUX_DEMUX_SYSTEM
    port map(
        DATA_A => DATA_A,
        DATA_B => DATA_B,
        DATA_C => DATA_C,
        DATA_D => DATA_D,

        SEL_MUX   => SEL_MUX,
        SEL_DEMUX => SEL_DEMUX,

        EN_MUX   => EN_MUX,
        EN_DEMUX => EN_DEMUX,

        Y0 => Y0,
        Y1 => Y1,
        Y2 => Y2,
        Y3 => Y3
    );

    -- Stimulus Process
    stim_proc : process
    begin

        -- ===============================
        -- TEST 1 : System Disabled
        -- ===============================

        EN_MUX   <= '0';
        EN_DEMUX <= '0';

        DATA_A <= "0001";
        DATA_B <= "0010";
        DATA_C <= "0100";
        DATA_D <= "1000";

        wait for 10 ns;

        assert (Y0="0000" and Y1="0000" and Y2="0000" and Y3="0000")
        report "FAIL T1: Outputs must all be zero"
        severity ERROR;

        -- ===============================
        -- TEST 2 : Route DATA_A -> Y0
        -- ===============================

        EN_MUX   <= '1';
        EN_DEMUX <= '1';

        DATA_A <= "1010";

        SEL_MUX   <= "00";
        SEL_DEMUX <= "00";

        wait for 10 ns;

        assert Y0 = "1010"
        report "FAIL T2"
        severity ERROR;

        -- ===============================
        -- TEST 3 : Route DATA_B -> Y1
        -- ===============================

        DATA_B <= "1100";

        SEL_MUX   <= "01";
        SEL_DEMUX <= "01";

        wait for 10 ns;

        assert Y1 = "1100"
        report "FAIL T3"
        severity ERROR;

        -- ===============================
        -- TEST 4 : Route DATA_C -> Y2
        -- ===============================

        DATA_C <= "0110";

        SEL_MUX   <= "10";
        SEL_DEMUX <= "10";

        wait for 10 ns;

        assert Y2 = "0110"
        report "FAIL T4"
        severity ERROR;

        -- ===============================
        -- TEST 5 : Route DATA_D -> Y3
        -- ===============================

        DATA_D <= "1111";

        SEL_MUX   <= "11";
        SEL_DEMUX <= "11";

        wait for 10 ns;

        assert Y3 = "1111"
        report "FAIL T5"
        severity ERROR;

        report "INFO: ALL SYSTEM TESTS PASSED"
        severity NOTE;

        wait;

    end process;

end architecture;