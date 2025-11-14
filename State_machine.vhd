--déclaration des librairie

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity state_machine is
    port(clk, rst, timer_100ms_end, count_to_3, count_to_15 : in std_logic;
    chip_select, start_100ms_timer, go_counter, register_enable, restart_counter: out std_logic);
end state_machine;

architecture Beh of state_machine is

    type state is (start, wait_100ms, start_conversion, read_conversion); -- 4 état
    signal ep, es: state;

begin

	-- process sequentiel
   process(clk,rst)
   begin
    
		if(rst='0') then
			ep <= start; --état initial
   	elsif(rising_edge(clk)) then
   		ep<=es;
   	end if;
	end process;
    
	-- process sorties
   process(ep)
   begin
    
		case ep is
			when start =>
				chip_select <= '1';
				start_100ms_timer <= '0';
				go_counter <= '0';
				register_enable <= '0';
				restart_counter <= '1';
			when wait_100ms =>
				chip_select <= '1';
				start_100ms_timer <= '1';
				go_counter <= '0';
				register_enable <= '0';
				restart_counter <= '1';
			when start_conversion =>
				chip_select <= '0';
				start_100ms_timer <= '0';
				go_counter <= '1';
				register_enable <= '0';
				restart_counter <= '0';
			when read_conversion =>
				chip_select <= '0';
				start_100ms_timer <= '0';
				go_counter <= '1';
				register_enable <= '1';
				restart_counter <= '0';
			when others =>
				chip_select <= '1';
				start_100ms_timer <= '0';
				go_counter <= '0';
				register_enable <= '0';
				restart_counter <= '1';
   	 end case;
    end process;
    
    -- process combinatoire
    process(ep, timer_100ms_end, count_to_3, count_to_15)
    begin
   	 case ep is
   	 
   		 when start =>
   			 es <= wait_100ms;
   		 when wait_100ms =>
   			 if(timer_100ms_end = '1') then
   				 es <= start_conversion;
				 else
					 es <= wait_100ms;
				 end if;
   		 when start_conversion =>
   			 if(count_to_3 = '1') then
   				 es <= read_conversion;
				 else
					 es <= start_conversion;
				 end if;
			when read_conversion =>
   			 if(count_to_15 = '1') then
   				 es <= wait_100ms;
				 else
					 es <= read_conversion;
				 end if;
			 when others =>
			    es <= start;
   	 end case;
   	 
    end process;
end Beh;
