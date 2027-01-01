library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity adder_8bit is port(
	A, B : in unsigned(7 downto 0);
	C	  : out unsigned(8 downto 0) );

end adder_8bit;
	
architecture rtl of adder_8bit is

	begin	
		C <= resize(A, 9) + resize(B,9);
		
end rtl;
	
