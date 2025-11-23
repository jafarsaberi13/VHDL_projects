library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity decoder2x4_beh is
port(A : in std_logic_vector(1 downto 0);
		En : in std_logic;
		B : out std_logic_vector(3 downto 0));
end decoder2x4_beh;

architecture Behavioral of decoder2x4_beh is
begin 
process (En, A)
begin
 if (En ='1') then
	case A is 
			when "00" => 
				B <="0001";
			when  "01" =>
				B <= "0010";
			when "10" =>
				B <= "0100";
			when "11" =>
				B <= "1000";
				
			when others => 
				B <="0000";
		end case;
		
		else 
		b <="0000";
		
		end if;
		end process;

end Behavioral;
