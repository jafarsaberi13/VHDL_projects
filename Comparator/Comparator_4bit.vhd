library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity comparator_4bit is
port (A ,B :in std_logic_vector(3 downto 0);
		G,E,L : out std_logic
);
end comparator_4bit;

architecture Behavioral of comparator_4bit is

begin
process(A,B)
begin

if (A(3) > B(3)) then
		G <= '1';
		E <= '0';
		L <= '0';
		
elsif (A(2) > B(2)) then
		G <= '1';
		E <= '0';
		L <= '0';
		
elsif (A(1) > B(1)) then
		G <= '1';
		E <= '0';
		L <= '0';
elsif (A(0) > B(0)) then
		G <= '1';
		E <= '0';
		L <= '0';
		
		
elsif (A(3) < B(3)) then
		G <= '0';
		E <= '0';
		L <= '1';
		
elsif (A(2) < B(2)) then
		G <= '0';
		E <= '0';
		L <= '1';
		
elsif (A(1) < B(1)) then
		G <= '0';
		E <= '0';
		L <= '1';
elsif (A(0) < B(0)) then
		G <= '0';
		E <= '0';
		L <= '1';
		
		
else 
		G <= '0';
		E <= '1';
		L <= '0';
		
		
		end if;
end process;
end Behavioral;

