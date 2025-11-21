library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Half_adder is
port (
			in_1 : in std_logic;
			in_2 : in std_logic;
			out_1 : out std_logic;
			out_2 : out std_logic);
end Half_adder;

architecture Behavioral of Half_adder is
component xor_gate
port ( 
	in_a ,in_b : in std_logic;
	out_c : out std_logic);
end component;

component and_gate
port ( 
	in_a ,in_b : in std_logic;
	out_c : out std_logic);
	end component;


begin
and_ins : and_gate
port map (
			
			in_a => in_1,
			in_b => in_2,
			out_c => out_2);
			

xor_ins : xor_gate
port map (
			
			in_a => in_1,
			in_b => in_2,
			out_c => out_1);
			


end Behavioral;