--déclaration des librairie

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity divider is
    
    generic(COUNTS_FOR_EACH_LOGIC_STATE: natural:=2500); --nombre de comptes pour l'état haut et bas (temps_desire / 20ns)
    port(clk, rst: in std_logic; 
    clk_divided: out std_logic);
end divider;


architecture Beh of divider is

begin
    
    --timer
    process(clk, rst)
   	 variable temp:integer range 0 to COUNTS_FOR_EACH_LOGIC_STATE;
		 variable clock_div_temp: std_logic;
    begin
   	 if(rst = '0') then
   		 temp:=0;
			 clock_div_temp:='0';
   	 elsif(rising_edge(clk)) then
   		 temp := temp+1;
   		 if(temp = COUNTS_FOR_EACH_LOGIC_STATE) then
   			 temp:=0;
   			 clock_div_temp := not clock_div_temp;
   		 end if;
   	 end if;
		 clk_divided <= clock_div_temp;
    end process;
    
end Beh;