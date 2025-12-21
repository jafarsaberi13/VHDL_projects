--------------------------------------------------------------------------------
-- Company: 
-- Engineer:
--
-- Create Date:   13:57:04 10/16/2025
-- Design Name:   
-- Module Name:   /home/ise/ISE_SHARED/LAB3/tb_ripple_counterr.vhd
-- Project Name:  LAB3
-- Target Device:  
-- Tool versions:  
-- Description:   
-- 
-- VHDL Test Bench Created by ISE for module: ripple_counter
-- 
-- Dependencies:
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
--
-- Notes: 
-- This testbench has been automatically generated using types std_logic and
-- std_logic_vector for the ports of the unit under test.  Xilinx recommends
-- that these types always be used for the top-level I/O of a design in order
-- to guarantee that the testbench will bind correctly to the post-implementation 
-- simulation model.
--------------------------------------------------------------------------------
LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
 
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--USE ieee.numeric_std.ALL;
 
ENTITY tb_ripple_counterr IS
END tb_ripple_counterr;
 
ARCHITECTURE behavior OF tb_ripple_counterr IS 
 
    -- Component Declaration for the Unit Under Test (UUT)
 
    COMPONENT ripple_counter
    PORT(
         T : IN  std_logic;
         Clock : IN  std_logic;
         Q : OUT  std_logic_vector(3 downto 0)
        );
    END COMPONENT;
    

   --Inputs
   signal T : std_logic := '0';
   signal Clock : std_logic := '0';

 	--Outputs
   signal Q : std_logic_vector(3 downto 0);

   -- Clock period definitions
   constant Clock_period : time := 10 ns;
 
BEGIN
 
	-- Instantiate the Unit Under Test (UUT)
   uut: ripple_counter PORT MAP (
          T => T,
          Clock => Clock,
          Q => Q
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
		 reset <= '0';  -- Active low reset
      wait for 40 ns;
      reset <= '1';  -- Release reset
      
      wait for 60 ns;	

      report "Starting ripple counter test...";
      
      -- Enable counter (T=1)
      T <= '1';
      wait for 300 ns; 
      
      -- Monitor values
      report "Counter value after 300ns: " & integer'image(Q_int);
      
      T <= '0';
      wait for 100 ns;
      wait;
   end process;

END;
