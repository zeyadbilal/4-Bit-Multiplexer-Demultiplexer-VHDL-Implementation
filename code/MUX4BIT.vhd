-- ============================================================
-- Module   : MUX4BIT
-- Purpose  : 4-to-1 Multiplexer, 4-bit wide data buses
-- Author   : [Student Name]
-- Date     : [Date]
-- Standard : VHDL-2008
-- Notes    : Combinational logic. No clock dependency.
--             EN=1 routes selected input to output.
--             EN=0 forces output to 0000.
-- ============================================================
 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity MUX4BIT is
    Port (
        DATA_A : in  STD_LOGIC_VECTOR(3 downto 0);  -- Input channel A
        DATA_B : in  STD_LOGIC_VECTOR(3 downto 0);  -- Input channel B
        DATA_C : in  STD_LOGIC_VECTOR(3 downto 0);  -- Input channel C
        DATA_D : in  STD_LOGIC_VECTOR(3 downto 0);  -- Input channel D
        SEL    : in  STD_LOGIC_VECTOR(1 downto 0);  -- 2-bit selection
        EN     : in  STD_LOGIC;                      -- Active-high enable
        Y_OUT  : out STD_LOGIC_VECTOR(3 downto 0)   -- Selected output
    );
end entity MUX4BIT;
 
architecture Behavioral of MUX4BIT is
begin
    -- Combinational MUX process
    -- Full sensitivity list ensures no delta-cycle latency issues
    mux_process : process(DATA_A, DATA_B, DATA_C, DATA_D, SEL, EN)
    begin
        if EN = '1' then
            case SEL is
                when "00"   => Y_OUT <= DATA_A;
                when "01"   => Y_OUT <= DATA_B;
                when "10"   => Y_OUT <= DATA_C;
                when "11"   => Y_OUT <= DATA_D;
                -- 'others' handles X/U/Z values during simulation startup
                when others => Y_OUT <= (others => '0');
            end case;
        else
            -- EN=0: disable output (force zero)
            Y_OUT <= (others => '0');
        end if;
    end process mux_process;
end architecture Behavioral;
