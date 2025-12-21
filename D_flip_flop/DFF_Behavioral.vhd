library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DFF is
port (D ,reset ,Clock: in std_logic;
		Q : out std_logic	);
end DFF;


architecture Behavioral of DFF is
begin
	process(Clock,reset) begin --

		if (reset  = '0') then -- Asynchronous active low reset
			Q <= '0';
		elsif rising_edge (Clock) then
			Q <= D;
			
		end if;

	end process;

end Behavioral;