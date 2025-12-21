library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TFF_synch is
port (T ,reset ,Clock : in std_logic;
		Q : out std_logic	);
end TFF;

architecture Behavioral of TFF_synch is
signal temp : std_logic;
begin
process(Clock)
begin

if rising_edge (Clock) then

	if (reset  = '0') then -- active low reset
	temp <= '0';


	elsif (T = '1') then
		temp <= not temp;
	elsif (T = '0') then
		temp <= temp;
	end if;
end if;

end process;
Q <= temp;


end Behavioral;


