library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity full_adder is
port (I1 , I2 ,c_in : in std_logic;
		 s , c_out : out std_logic);
		
end full_adder;

architecture Structural of full_adder is

signal internal_segnal_0 : std_logic;
signal internal_segnal_1:std_logic;
signal internal_segnal_2:std_logic;


component Half_adder
port ( in_1 , in_2 : in std_logic;
		out_1 , out_2 : out std_logic);
end component;

begin

Half_adder1 : Half_adder
port map ( in_1 => I1 ,
			in_2 => I2,
			out_1 => internal_segnal_0,  -- sum of half adder 1
			out_2 => internal_segnal_1); -- carry of half adder 1

			Half_adder2 : Half_adder
port map ( in_1 => internal_segnal_0 ,
			in_2 => c_in,
			out_1 => s,
			out_2 => internal_segnal_2);


c_out <= internal_segnal_1 or internal_segnal_2;

end Structural;

