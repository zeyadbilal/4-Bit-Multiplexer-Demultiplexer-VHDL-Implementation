-- ============================================================
-- Module   : DEMUX4BIT
-- Purpose  : 1-to-4 Demultiplexer, 4-bit wide data buses
-- Author   : [Student Name]
-- Date     : [Date]
-- Standard : VHDL-2008
-- Notes    : Non-selected outputs are FORCED to 0000.
--             This prevents latch inference in synthesis.
--             EN=0 forces all outputs to 0000.
-- ============================================================
 
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
 
entity DEMUX4BIT is
    Port (
        X_IN  : in  STD_LOGIC_VECTOR(3 downto 0);  -- 4-bit data input
        SEL   : in  STD_LOGIC_VECTOR(1 downto 0);  -- 2-bit selection
        EN    : in  STD_LOGIC;                      -- Active-high enable
        Y0    : out STD_LOGIC_VECTOR(3 downto 0);  -- Output channel 0
        Y1    : out STD_LOGIC_VECTOR(3 downto 0);  -- Output channel 1
        Y2    : out STD_LOGIC_VECTOR(3 downto 0);  -- Output channel 2
        Y3    : out STD_LOGIC_VECTOR(3 downto 0)   -- Output channel 3
    );
end entity DEMUX4BIT;
 
architecture Behavioral of DEMUX4BIT is
begin
    -- Combinational DEMUX process
    -- Default assignments MUST appear before the case statement.
    -- Without them, synthesis would infer latches on Y0-Y3 because
    -- not every output is explicitly driven in every case branch.
    demux_process : process(X_IN, SEL, EN)
    begin
        -- Step 1: Default all outputs to zero (latch prevention)
        Y0 <= (others => '0');
        Y1 <= (others => '0');
        Y2 <= (others => '0');
        Y3 <= (others => '0');
 
        -- Step 2: Route input only if enabled
        if EN = '1' then
            case SEL is
                when "00"   => Y0 <= X_IN;
                when "01"   => Y1 <= X_IN;
                when "10"   => Y2 <= X_IN;
                when "11"   => Y3 <= X_IN;
                when others => null;  -- No action; defaults already applied
            end case;
        end if;
        -- EN=0: all outputs remain at the default 0000 set above
    end process demux_process;
end architecture Behavioral;
