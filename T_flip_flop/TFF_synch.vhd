----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    12:27:18 10/13/2025 
-- Design Name: 
-- Module Name:    TFF - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TFF is
port (T ,reset ,Clock : in std_logic;
		Q : out std_logic	);
end TFF;

architecture Behavioral of TFF is
    signal temp : std_logic := '0';  -- Initialize the signal
begin
    process(Clock, reset)  -- Add reset to sensitivity list
    begin
        if reset = '0' then  -- Active low reset
            temp <= '0';
        elsif rising_edge(Clock) then
            if T = '1' then
                temp <= not temp;
            else
                temp <= temp;  -- This line is redundant but clear
            end if;
        end if;

end process;
Q <= temp;


end Behavioral;

