library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity xor_gate is
port ( in_a : in std_logic;
		 in_b : in std_logic;
		 out_c : out std_logic);
end xor_gate;

architecture Behavioral of xor_gate is

begin

out_c <= in_a xor in_b;
end Behavioral;
