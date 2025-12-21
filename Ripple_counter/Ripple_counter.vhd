----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date:    13:45:11 10/16/2025 
-- Design Name: 
-- Module Name:    ripple_counter - Behavioral 
-- Project Name: 
-- Target Devices: 
-- Tool versions: 
-- Description: 
--
-- Dependencies: 
--
-- Revision: 
-- Revision 0.01 - File Created
-- Additional Comments: 
--
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx primitives in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ripple_counter is
port( 
		T,Clock,reset : in std_logic;
		Q : out std_logic_vector(3 downto 0)

);
end ripple_counter;

architecture Behavioral of ripple_counter is
 component TFF is
        port (
				T ,reset ,Clock : in std_logic;
				Q : out std_logic
        );
    end component;
	 
	 
signal Q0_not,Q1_not,Q2_not : std_logic;
signal Q_temp : std_logic_vector(3 downto 0) := "0000";
begin

   Tff0 : TFF
    port map(
        Clock => Clock,
        T => T,
        reset => reset,
        Q => Q_temp(0)
    );



  Tff1 : TFF
    port map(
        Clock => Q0_not,  
        T => T,
        reset => reset,
        Q => Q_temp(1)
    );

    Tff2 : TFF
    port map(
        Clock => Q1_not,  
        T => T,
        reset => reset,
        Q => Q_temp(2)
    );
	 
	 
    Tff3 : TFF
    port map(
        Clock => Q2_not,  
        T => T,
        reset => reset,
        Q => Q_temp(3)
    );
	 Q <= Q_temp;
    Q0_not <= not Q_temp(0);
    Q1_not <= not Q_temp(1);
    Q2_not <= not Q_temp(2);



end Behavioral;

