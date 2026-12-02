library IEEE;
  use IEEE.std_logic_1164.all;
  use IEEE.numeric_std.all;

-- Complete Message 1
-- This simulation is used to check the behavoir of CNV component to a long message (32 bit)
-- which bit changes at every clock.

-- For this purpose I used the ConvolutionalCodesGenerator.cpp code.
-- The transmitted message is the following:
-- message = 10011101001010101100011110010001
-- expected:
-- a_k_out = 10011101001010101100011110010001
-- c_k_out = 10000111111110110011011011100001

entity complete_message_1_tb is 
end entity;

architecture beh of complete_message_1_tb is
  
  -- Clock period
  constant clk_period : time := 100 ns;

  -- Message informations
  constant MSG_LEN    : positive := 32;
  constant MSG_IN     : std_logic_vector(0 to MSG_LEN - 1) := "10011101001010101100011110010001";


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

  p_SIMULATION : process
  begin

    reset       <= '0';
    i_valid_ext <= '0';
    a_k_in_ext  <= '0';
    wait for 3 * clk_period;

    wait until rising_edge(clk);
    reset <= '1';
    wait for 5 * clk_period;
    wait until rising_edge(clk);

    for i in 0 to MSG_LEN - 1 loop
      a_k_in_ext  <= MSG_IN(i);
      i_valid_ext <= '1';
      wait until rising_edge(clk);
    end loop;

    i_valid_ext <= '0';
    a_k_in_ext  <= '0';

    wait for 5 * clk_period;
    testing <= false;
    wait;
  end process;

  
end architecture;