library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.math_real.all;

entity timer is

	generic(
		INTERVAL_IN_US : natural := 1
	);
	port(
		clk , rst, enable : in std_logic; -- Pensé pour travailler avec une horloge de 1Mhz
		pulse : out std_logic
	);
end timer;

architecture behavior of timer is

	
	
begin
	
	process(clk, rst)
	
		variable counter : natural range 0 to INTERVAL_IN_US;
		
	begin
	
		if rst = '0' then
			pulse <= '0';
			counter := 0; 
		elsif rising_edge(clk) then
			if enable = '1' then
				if counter = INTERVAL_IN_US then
					pulse <= '1';
					counter := 0;
				else
					pulse <= '0';
					counter := counter + 1;
				end if;
			else
				counter := 0;
				pulse <= '0';
			end if;
		end if;
		
	end process;
end behavior;