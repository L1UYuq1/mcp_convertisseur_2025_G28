--- libraries
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;


entity shift_register is
    
    port(
   	 clk, rst, shift, serial_data : in std_logic;
   	 dout: out std_logic_vector(11 downto 0)
    );
end shift_register;

architecture Behavior of shift_register is

begin

    process(clk, rst)
	 
   	 variable doutt: std_logic_vector (11 downto 0);
    
	 begin
   	 if(rst='0') then
   		 doutt := (others => '0');
			 
   	 elsif(rising_edge(clk)) then
		 
			if(shift = '1') then
				doutt := doutt(10 downto 0) & serial_data;
			else
				doutt := doutt;
			end if;
		 end if;
		 
		 dout <= doutt;
    
	 end process;
    
end Behavior;


