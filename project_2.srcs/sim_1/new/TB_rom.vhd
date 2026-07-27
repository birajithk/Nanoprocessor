----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 18.05.2025 08:38:19
-- Design Name: 
-- Module Name: TB_rom - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity TB_rom is
--  Port ( );
end TB_rom;
architecture Behavioral of TB_rom is

component rom is
    Port ( Address : in STD_LOGIC_VECTOR (2 downto 0);
       Data : out STD_LOGIC_VECTOR (11 downto 0));
end component;
signal Address: std_logic_vector(2 downto 0);
signal Data: std_logic_vector(11 downto 0);
begin
UUT : rom PORT MAP(
    Address=>Address,
    Data=>Data);
process begin
   Address <="000";
   wait for 100ns;
   Address<="001";
   wait for 100ns;
   Address <="100";
   wait for 100ns;
   Address <="111";
  wait ;

end process;

end Behavioral;
