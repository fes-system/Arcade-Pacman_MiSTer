-- SPDX-License-Identifier: GPL-3.0-or-later
-- FES: written for fes-system in place of upstream's dpram.vhd, which carries
-- no licence. Two-port RAM with upstream's entity: each port has its enable,
-- reads are registered and a port that writes reads back the new data.
-- Agilex 5 has no two-port block RAM with two clocks, and every instance in
-- this core drives both clocks from one net, so clock_a clocks both ports.
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dpram is
	generic (
		addr_width_g : integer := 8;
		data_width_g : integer := 8
	);
	port (
		address_a : in  std_logic_vector(addr_width_g-1 downto 0);
		address_b : in  std_logic_vector(addr_width_g-1 downto 0);
		clock_a   : in  std_logic := '1';
		clock_b   : in  std_logic;
		data_a    : in  std_logic_vector(data_width_g-1 downto 0);
		data_b    : in  std_logic_vector(data_width_g-1 downto 0) := (others => '0');
		enable_a  : in  std_logic := '1';
		enable_b  : in  std_logic := '1';
		wren_a    : in  std_logic := '0';
		wren_b    : in  std_logic := '0';
		q_a       : out std_logic_vector(data_width_g-1 downto 0);
		q_b       : out std_logic_vector(data_width_g-1 downto 0)
	);
end entity;

architecture rtl of dpram is
	type memory_t is array (0 to 2**addr_width_g-1) of std_logic_vector(data_width_g-1 downto 0);
	shared variable memory : memory_t := (others => (others => '0'));
begin
	port_a : process (clock_a)
	begin
		if rising_edge(clock_a) then
			if enable_a = '1' then
				if wren_a = '1' then
					memory(to_integer(unsigned(address_a))) := data_a;
				end if;
				q_a <= memory(to_integer(unsigned(address_a)));
			end if;
		end if;
	end process;

	port_b : process (clock_a)
	begin
		if rising_edge(clock_a) then
			if enable_b = '1' then
				if wren_b = '1' then
					memory(to_integer(unsigned(address_b))) := data_b;
				end if;
				q_b <= memory(to_integer(unsigned(address_b)));
			end if;
		end if;
	end process;
end architecture;
