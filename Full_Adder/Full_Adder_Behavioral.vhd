library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity full_adder_behavioral is
port (I1 , I2 ,c_in : in std_logic;
		 s , c_out : out std_logic);
end full_adder_behavioral;

architecture Behavioral of full_adder_behavioral is

begin
s <= I1 xor I2 xor c_in; --sum 
c_out <= (I1 and I2) or (I1 and c_in) or (I2 and c_in); 

end Behavioral;