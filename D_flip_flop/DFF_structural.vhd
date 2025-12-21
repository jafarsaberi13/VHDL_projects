library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity DFF_Struc is
	port (D,CLR,Clock : in std_logic;
			Q,Q_not : out std_logic);
end DFF_Struc;


architecture Structural of DFF_Struc is
signal out1,out2,out3, out4, out5, out6 : std_logic;
	begin
		out4 <= not(D and CLR and out3); --for nand number 4
		out3 <= not(out4 and Clock and out2); -- for nand nmber 3
		out2 <= not(out1 and Clock and CLR); -- for nand nmber 2
		out1 <= not(out4 and out2);  -- for nand nmber 1
		
		out5 <= not(out2 and out6); 
		out6 <= not(out3 and out5);
		
		Q <= out5;  --output
		Q_not <= out6;
		

	end Structural;

