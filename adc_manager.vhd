
--- libraries
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;


entity adc_manager is
port(
	clk_50M, raz_n, serial_data : in std_logic;
	chip_select, clk_1Mhz : out std_logic;
	parallel_data: out std_logic_vector (11 downto 0)
);
end adc_manager;

architecture structural of adc_manager is

	-- Signals interns pour les connexions
	signal restart_counter, counter_enable, counter_in_3, counter_end, timer_100ms_start, timer_100ms_end, clk_1Mhz_signal, shift_enable : std_logic; 


begin

	-- Instance du diviseur pour générer l'horloge de 1MHz
	U1: entity work.divider
	generic map(COUNTS_FOR_EACH_LOGIC_STATE => 25)
	port map(
		clk => clk_50M,
		rst => raz_n, 
		clk_divided => clk_1Mhz_signal
	);

	-- Instance du compteur jusqu'à 15
	U2: entity work.counter
	generic map(MAX_COUNT => 15) 
	port map(
		clk => clk_1Mhz_signal, 
		rst => raz_n, 
		go => counter_enable, 
		restart => restart_counter,
		pass_by_3 => counter_in_3,
		rollover => counter_end,
		dout => open
	);
	
	-- Instance du registre à décalage
	U3: entity work.shift_register
	port map(
		clk => clk_1Mhz_signal, 
		rst => raz_n, 
		shift => shift_enable, 
		serial_data => serial_data,
   	dout => parallel_data
	);
	
	-- Instance du timer de 100ms
	U4: entity work.timer
	generic map(INTERVAL_IN_US => 100000) 
	port map(
		clk => clk_1Mhz_signal, 
		rst => raz_n, 
		enable => timer_100ms_start,
		pulse => timer_100ms_end
	);
	
	-- Instance de la machine à états
	U5: entity work.state_machine
	port map(
		clk => clk_1Mhz_signal, 
		rst => raz_n, 
		timer_100ms_end => timer_100ms_end, 
		count_to_3 => counter_in_3, 
		count_to_15 => counter_end, 
		chip_select => chip_select, 
		start_100ms_timer => timer_100ms_start,
		go_counter => counter_enable, 
		register_enable => shift_enable,
		restart_counter => restart_counter
	);
	
	clk_1Mhz <= clk_1Mhz_signal;
		

end structural;