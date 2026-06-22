-- ============================================================
-- Testbench : TB_MUX4BIT
-- Purpose   : Self-checking testbench for MUX4BIT
--             Covers: all SEL combinations, EN control,
--             dynamic input changes, all-zero, all-one patterns
-- ============================================================
 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity TB_MUX4BIT is
end entity TB_MUX4BIT;
 
architecture Behavioral of TB_MUX4BIT is
 
    -- VHDL-2008 direct instantiation — no component declaration needed
    signal DATA_A : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_B : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_C : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal DATA_D : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal SEL    : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');
    signal EN     : STD_LOGIC := '0';
    signal Y_OUT  : STD_LOGIC_VECTOR(3 downto 0);
 
begin
 
    UUT: entity work.MUX4BIT
        port map (
            DATA_A => DATA_A, DATA_B => DATA_B,
            DATA_C => DATA_C, DATA_D => DATA_D,
            SEL    => SEL,    EN     => EN,
            Y_OUT  => Y_OUT
        );
 
    tb_stimulus : process
    begin
        -- ── Test Group 1: EN = 0, output must be forced to 0000 ──
        EN <= '0'; SEL <= "00";
        DATA_A <= "1111"; DATA_B <= "1010"; DATA_C <= "0101"; DATA_D <= "0011";
        wait for 10 ns;
        assert Y_OUT = "0000"
            report "FAIL T1: Output must be 0000 when EN=0" severity ERROR;
 
        -- ── Test Group 2: EN = 1, route each channel ──
        EN <= '1';
        DATA_A <= "0001"; DATA_B <= "0010"; DATA_C <= "0100"; DATA_D <= "1000";
 
        SEL <= "00"; wait for 10 ns;
        assert Y_OUT = "0001"
            report "FAIL T2a: SEL=00 should route DATA_A=0001" severity ERROR;
 
        SEL <= "01"; wait for 10 ns;
        assert Y_OUT = "0010"
            report "FAIL T2b: SEL=01 should route DATA_B=0010" severity ERROR;
 
        SEL <= "10"; wait for 10 ns;
        assert Y_OUT = "0100"
            report "FAIL T2c: SEL=10 should route DATA_C=0100" severity ERROR;
 
        SEL <= "11"; wait for 10 ns;
        assert Y_OUT = "1000"
            report "FAIL T2d: SEL=11 should route DATA_D=1000" severity ERROR;
 
        -- ── Test Group 3: Dynamic input change while SEL is held ──
        SEL <= "00";
        DATA_A <= "1111"; wait for 10 ns;
        assert Y_OUT = "1111"
            report "FAIL T3a: Output must update when DATA_A changes" severity ERROR;
 
        DATA_A <= "0000"; wait for 10 ns;
        assert Y_OUT = "0000"
            report "FAIL T3b: Output must follow DATA_A=0000" severity ERROR;
 
        -- ── Test Group 4: All-ones pattern on each channel ──
        DATA_A <= "1111"; DATA_B <= "1111"; DATA_C <= "1111"; DATA_D <= "1111";
 
        SEL <= "00"; wait for 10 ns;
        assert Y_OUT = "1111" report "FAIL T4a" severity ERROR;
        SEL <= "01"; wait for 10 ns;
        assert Y_OUT = "1111" report "FAIL T4b" severity ERROR;
        SEL <= "10"; wait for 10 ns;
        assert Y_OUT = "1111" report "FAIL T4c" severity ERROR;
        SEL <= "11"; wait for 10 ns;
        assert Y_OUT = "1111" report "FAIL T4d" severity ERROR;
 
        -- ── Test Group 5: Alternating pattern ──
        DATA_A <= "1010"; DATA_B <= "0101"; DATA_C <= "1100"; DATA_D <= "0011";
        SEL <= "00"; wait for 10 ns;
        assert Y_OUT = "1010" report "FAIL T5a" severity ERROR;
        SEL <= "01"; wait for 10 ns;
        assert Y_OUT = "0101" report "FAIL T5b" severity ERROR;
        SEL <= "10"; wait for 10 ns;
        assert Y_OUT = "1100" report "FAIL T5c" severity ERROR;
        SEL <= "11"; wait for 10 ns;
        assert Y_OUT = "0011" report "FAIL T5d" severity ERROR;
 
        report "INFO: All MUX4BIT tests PASSED." severity NOTE;
        wait; -- End simulation
    end process tb_stimulus;
 
end architecture Behavioral;
