library IEEE;
  use IEEE.std_logic_1164.all;
  use IEEE.numeric_std.all;

-- Base Simulation
-- This simulation is used to check if there's no projectation error
-- in the convolutional code generator basic behavior 

entity base_simulation_tb is 
end entity;

architecture beh of base_simulation_tb is
  
  -- Clock period
  constant clk_period : time := 100 ns;

  -- Convolutional code generator
  component CNV is 
    port (
      clk     : in std_logic;
      rst     : in std_logic;
      a_k_in  : in std_logic;
      i_valid : in std_logic;
      a_k_out : out std_logic;
      c_k     : out std_logic;
      o_valid : out std_logic
    );
  end component;

  -- Signals
  signal clk : std_logic := '0';
  signal reset : std_logic := '0';
  signal a_k_in_ext : std_logic := '0';
  signal i_valid_ext : std_logic := '0';
  signal a_k_out_ext : std_logic;
  signal c_k_out_ext : std_logic; 
  signal o_valid_ext : std_logic;
  signal testing : boolean := true;

begin
  
  -- Setting clock wave
  clk <= not clk after clk_period/2 when testing else '0';

  DUT : CNV
  port map(
    clk     => clk,
    rst     => reset,
    a_k_in   => a_k_in_ext,
    i_valid => i_valid_ext,
    a_k_out => a_k_out_ext,
    c_k     => c_k_out_ext,
    o_valid => o_valid_ext
  );

  p_SIMULATION: process(clk, reset)
    variable t : integer := 0;
  begin
    if rising_edge(clk) then
      case t is

        -- Testing reset signal
        when 5 =>
          reset <= '1';
        -----------------------

        -- Testing logic behavoir
        when 10 =>
          a_k_in_ext <= '1';
          i_valid_ext <= '1';

        when 11 =>
          a_k_in_ext <= '0';
          i_valid_ext <= '0';

        when 15 =>
          a_k_in_ext <= '1';
          i_valid_ext <= '1';

        when 16 =>
          a_k_in_ext <= '0';
          i_valid_ext <= '0';

        when 20 => 
          i_valid_ext <= '1';
        
        when 21 =>
          i_valid_ext <= '0';
        --------------------------

        -- Testing reset behavoir
        when 30 => 
          reset <= '0';
          i_valid_ext <= '1';
          a_k_in_ext <= '1';

        when 31 =>
          i_valid_ext <= '0';
          a_k_in_ext <= '0';
        --------------------------

        when 50 => 
          testing <= false;
          when others => null;
      end case;
      t := t+1;
    end if;
  end process;

  
end architecture;