library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;


entity decoder2x4 is
port(A : in std_logic_vector(1 downto 0);
		B : out std_logic_vector(3 downto 0));
end decoder2x4;

 architecture Structural of decoder2x4 is


begin
B(0) <= (not A(0)) and (not A(1));
B(1) <= (A(0)) and ( not A(1));
B(2) <= (not A(0)) and (A(1));
B(3) <= (A(0)) and (A(1));

end Structural;
