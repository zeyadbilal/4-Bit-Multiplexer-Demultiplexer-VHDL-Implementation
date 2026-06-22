-- ============================================================
-- Module   : MUX_DEMUX_SYSTEM
-- Purpose  : Top-level hierarchical wrapper connecting MUX4BIT
--             output directly into DEMUX4BIT input.
--             Demonstrates hierarchical component instantiation.
-- ============================================================
 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity MUX_DEMUX_SYSTEM is
    Port (
        DATA_A    : in  STD_LOGIC_VECTOR(3 downto 0);
        DATA_B    : in  STD_LOGIC_VECTOR(3 downto 0);
        DATA_C    : in  STD_LOGIC_VECTOR(3 downto 0);
        DATA_D    : in  STD_LOGIC_VECTOR(3 downto 0);
        SEL_MUX   : in  STD_LOGIC_VECTOR(1 downto 0);  -- MUX selection
        SEL_DEMUX : in  STD_LOGIC_VECTOR(1 downto 0);  -- DEMUX selection
        EN_MUX    : in  STD_LOGIC;
        EN_DEMUX  : in  STD_LOGIC;
        Y0, Y1, Y2, Y3 : out STD_LOGIC_VECTOR(3 downto 0)
    );
end entity MUX_DEMUX_SYSTEM;
 
architecture Structural of MUX_DEMUX_SYSTEM is
    signal MUX_OUT : STD_LOGIC_VECTOR(3 downto 0);  -- Internal wire
begin
 
    U_MUX : entity work.MUX4BIT
        port map (
            DATA_A => DATA_A, DATA_B => DATA_B,
            DATA_C => DATA_C, DATA_D => DATA_D,
            SEL => SEL_MUX, EN => EN_MUX,
            Y_OUT => MUX_OUT
        );
 
    U_DEMUX : entity work.DEMUX4BIT
        port map (
            X_IN => MUX_OUT,  -- MUX drives DEMUX
            SEL => SEL_DEMUX, EN => EN_DEMUX,
            Y0 => Y0, Y1 => Y1, Y2 => Y2, Y3 => Y3
        );
 
end architecture Structural;
