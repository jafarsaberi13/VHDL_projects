LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY tb_dff_struct IS
END tb_dff_struct;
 
ARCHITECTURE behavior OF tb_dff_struct IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT DFF_Struc
    PORT(
         D : IN  std_logic;
         CLR : IN  std_logic;
         Clock : IN  std_logic;
         Q : OUT  std_logic;
         Q_not : OUT  std_logic
        );
    END COMPONENT;
    

   --Inputs
   signal D : std_logic := '0';
   signal CLR : std_logic := '0';
   signal Clock : std_logic := '0';

 	--Outputs
   signal Q : std_logic;
   signal Q_not : std_logic;

   -- Clock period definitions
   constant Clock_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: DFF_Struc PORT MAP (
          D => D,
          CLR => CLR,
          Clock => Clock,
          Q => Q,
          Q_not => Q_not
        );

   -- Clock process definitions
   Clock_process :process
   begin
		Clock <= '0';
		wait for Clock_period/2;
		Clock <= '1';
		wait for Clock_period/2;
   end process;
 

   -- Stimulus process
   stim_proc: process
   begin		
      -- hold reset state for 100 ns.
      wait for 100 ns;	

      wait for Clock_period*10;

      -- insert stimulus here
		CLR <= '0';
		D <='0';
		wait for 20 ns;
		
		CLR <= '1';
		D <= '1';
		wait for 20 ns;
		
		CLR <= '0';  -- active low reset
        D <= '0';
        wait for 30 ns;
		  
		  CLR <= '1';  -- release reset
        wait for 20 ns;

        -- Test case 1: D = 1, should set Q on rising edge
        D <= '1';
        wait for 40 ns;

      wait;
   end process;

END;
