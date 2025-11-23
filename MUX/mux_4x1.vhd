library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity mux4x1 is
port(A : in std_logic_vector(3 downto 0);
	  S : in std_logic_vector(1 downto 0);
	  B : out std_logic
);
end mux4x1;

architecture Behavioral of mux4x1 is

begin
process(A,S)
begin

	case S is 
			when "00" => 
				B <= A(0);
			when  "01" =>
				B <= A(1);
			when "10" =>
				B <= A(2);
			when "11" =>
				B <= A(3);
				
			when others => 
				B <= '0';
		end case;

end process;
end Behavioral;

