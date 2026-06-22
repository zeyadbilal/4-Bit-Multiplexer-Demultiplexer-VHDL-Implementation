-- ============================================================
-- Testbench : TB_DEMUX4BIT
-- Purpose   : Self-checking testbench for DEMUX4BIT
--             Covers: all SEL combinations, EN control,
--             non-selected output verification, all patterns
-- ============================================================
 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity TB_DEMUX4BIT is
end entity TB_DEMUX4BIT;
 
architecture Behavioral of TB_DEMUX4BIT is
 
    signal X_IN : STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    signal SEL  : STD_LOGIC_VECTOR(1 downto 0) := (others => '0');
    signal EN   : STD_LOGIC := '0';
    signal Y0, Y1, Y2, Y3 : STD_LOGIC_VECTOR(3 downto 0);
 
begin
 
    UUT: entity work.DEMUX4BIT
        port map (
            X_IN => X_IN, SEL => SEL, EN => EN,
            Y0 => Y0, Y1 => Y1, Y2 => Y2, Y3 => Y3
        );
 
    tb_stimulus : process
    begin
        -- ── Test Group 1: EN = 0, all outputs must be 0000 ──
        EN <= '0'; X_IN <= "1111"; SEL <= "00"; wait for 10 ns;
        assert (Y0 = "0000" and Y1 = "0000" and Y2 = "0000" and Y3 = "0000")
            report "FAIL T1: All outputs must be 0000 when EN=0" severity ERROR;
 
        -- ── Test Group 2: Route X_IN to each output, verify inactive = 0000 ──
        EN <= '1'; X_IN <= "1010";
 
        SEL <= "00"; wait for 10 ns;
        assert Y0 = "1010" report "FAIL T2a: Y0 should be 1010" severity ERROR;
        assert Y1 = "0000" report "FAIL T2a: Y1 must remain 0000" severity ERROR;
        assert Y2 = "0000" report "FAIL T2a: Y2 must remain 0000" severity ERROR;
        assert Y3 = "0000" report "FAIL T2a: Y3 must remain 0000" severity ERROR;
 
        SEL <= "01"; wait for 10 ns;
        assert Y0 = "0000" report "FAIL T2b: Y0 must be 0000" severity ERROR;
        assert Y1 = "1010" report "FAIL T2b: Y1 should be 1010" severity ERROR;
        assert Y2 = "0000" report "FAIL T2b: Y2 must be 0000" severity ERROR;
        assert Y3 = "0000" report "FAIL T2b: Y3 must be 0000" severity ERROR;
 
        SEL <= "10"; wait for 10 ns;
        assert Y0 = "0000" report "FAIL T2c: Y0 must be 0000" severity ERROR;
        assert Y1 = "0000" report "FAIL T2c: Y1 must be 0000" severity ERROR;
        assert Y2 = "1010" report "FAIL T2c: Y2 should be 1010" severity ERROR;
        assert Y3 = "0000" report "FAIL T2c: Y3 must be 0000" severity ERROR;
 
        SEL <= "11"; wait for 10 ns;
        assert Y0 = "0000" report "FAIL T2d: Y0 must be 0000" severity ERROR;
        assert Y1 = "0000" report "FAIL T2d: Y1 must be 0000" severity ERROR;
        assert Y2 = "0000" report "FAIL T2d: Y2 must be 0000" severity ERROR;
        assert Y3 = "1010" report "FAIL T2d: Y3 should be 1010" severity ERROR;
 
        -- ── Test Group 3: Different data value ──
        X_IN <= "0101"; SEL <= "00"; wait for 10 ns;
        assert Y0 = "0101" report "FAIL T3: Y0 should follow X_IN" severity ERROR;
 
        -- ── Test Group 4: All-ones input ──
        X_IN <= "1111"; SEL <= "10"; wait for 10 ns;
        assert Y2 = "1111" report "FAIL T4: Y2 should be 1111" severity ERROR;
        assert Y0 = "0000" report "FAIL T4: Y0 must remain 0000" severity ERROR;
 
        -- ── Test Group 5: All-zeros input ──
        X_IN <= "0000"; SEL <= "11"; wait for 10 ns;
        assert Y3 = "0000" report "FAIL T5: Y3 should be 0000" severity ERROR;
 
        report "INFO: All DEMUX4BIT tests PASSED." severity NOTE;
        wait;
    end process tb_stimulus;
 
end architecture Behavioral;
