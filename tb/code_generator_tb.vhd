library IEEE;
  use IEEE.std_logic_1164.all;
  use IEEE.numeric_std.all;

-- Code Generator Simulation
-- This simulation is used to test the CONV_GENERATOR component's logic.
-- It's a asynchronous component, so I don't need to define the clock signal

entity code_generator_tb is 
end entity;

architecture beh of code_generator_tb is


  -- Code generator 
  component CONV_GENERATOR is

    generic (
        A_WIDTH : natural := 6;
        C_WIDTH : natural := 11
    );

    port(
        a_in        : in    std_logic; -- Current input
        a_latest    : in    std_logic_vector(A_WIDTH - 1 downto 0); -- input buffer
        c_latest    : in    std_logic_vector(C_WIDTH - 1 downto 0); -- c buffer
        conv_output : out   std_logic
    );

    end component;

  -- Signals
  signal a_in_ext           : std_logic := '0';
  signal a_buffer_ext       : std_logic_vector(6 - 1 downto 0) := (others => '0');
  signal c_buffer_ext       : std_logic_vector(11 - 1 downto 0) := (others => '0');
  signal conv_output_ext    : std_logic;

  signal testing            : boolean := true;

begin

  DUT : CONV_GENERATOR
  port map(
    a_in => a_in_ext, 
    a_latest => a_buffer_ext, 
    c_latest => c_buffer_ext, 
    conv_output => conv_output_ext
  );

  p_SIMULATION: process
  begin
    

    ---- Testing a_in port

    wait for 100 ns;

    a_in_ext <= '1';

    wait for 100 ns;

    a_in_ext <= '0';

    ----------------------

    ---- Testing a_buffer

    -- Only buffer
    wait for 100 ns;

    a_buffer_ext <= "010000"; 

    wait for 100 ns;

    a_buffer_ext <= "001000";

    -- Buffer no changes
    wait for 100 ns;

    a_buffer_ext <= "100000";
    
    wait for 10 ns;

    a_buffer_ext <= "000100";

    wait for 10 ns;

    a_buffer_ext <= "000010";

    wait for 10 ns;

    a_buffer_ext <= "000001";

    -- Buffer and input
    wait for 100 ns;

    a_in_ext <= '1';

    wait for 100 ns;

    a_buffer_ext <= "011000";

    wait for 100 ns;

    a_in_ext <= '0';
    a_buffer_ext <= "000000";


    ---------------------

    ---- Testing B buffer

    -- Only buffer
    wait for 100 ns;

    c_buffer_ext <= "10000000000"; 

    wait for 100 ns;

    c_buffer_ext <= "00100000000"; 

    -- Buffer no changes
    wait for 100 ns;

    c_buffer_ext <= "01000000000";
    
    wait for 10 ns;

    c_buffer_ext <= "00010000000";

    wait for 10 ns;

    c_buffer_ext <= "00001000000";

    wait for 10 ns;

    c_buffer_ext <= "00000100000";

    wait for 10 ns;

    c_buffer_ext <= "00000010000";

    wait for 10 ns;

    c_buffer_ext <= "00000001000";

    wait for 10 ns;

    c_buffer_ext <= "00000000100";

    wait for 10 ns;

    c_buffer_ext <= "00000000010";

    wait for 10 ns;

    c_buffer_ext <= "00000000001";

    -- Buffer and input
    wait for 100 ns;
    c_buffer_ext <= "10000000000"; 
    a_in_ext <= '1';

    wait for 100 ns;
    c_buffer_ext <= "00100000000"; 

    wait for 100 ns;
    c_buffer_ext <= "10100000000"; 

    wait for 100 ns;
    a_in_ext <= '0';
    c_buffer_ext <= (others => '0');

    ---------------------

    ---- Testing both A and B buffer
    wait for 100 ns;
    a_in_ext <= '1';
    c_buffer_ext <= "10000000000"; 
    a_buffer_ext <= "010000"; 

    wait for 100 ns;
    a_in_ext <= '0';
    c_buffer_ext <= "10000000000"; 
    a_buffer_ext <= "010000"; 

    wait for 100 ns;
    a_in_ext <= '1';
    c_buffer_ext <= "10100000000"; 
    a_buffer_ext <= "011000"; 

    wait for 100 ns;
    a_in_ext <= '0';
    c_buffer_ext <= (others => '0'); 
    a_buffer_ext <= (others => '0'); 

    wait for 500 ns;
    testing <= false;

    wait for 100 ns;

    wait;
  end process;

  
end architecture;