library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Encoder4x2 is
port ( A : in std_logic_vector(3 downto 0);
		 B : out std_logic_vector(1 downto 0)
);
end Encoder4x2;

architecture Behavioral of Encoder4x2 is

begin
process (A)
begin
		case A is 
		when "0001" =>
			B <="00";
		when "0010" =>
			B <="01";
		when "0100" =>
			B <="10";
		when "1000" =>
			B <="11";
		when others => 
			B <= "00";
		end case;
		
end process;


end Behavioral;
